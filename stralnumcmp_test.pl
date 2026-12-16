require 'stralnumcmp.pl';

die unless(stralnumcmp("JPN-Z",		"JPN-A") > 0);	# just a ascii sort
die unless(stralnumcmp("2",		"1") > 0);	# just a ascii sort
die unless(stralnumcmp("vic1",		"vic0") > 0);
die unless(stralnumcmp("vic10",		"vic9") > 0);
die unless(stralnumcmp("10",		"9") > 0);
die unless(stralnumcmp("E10",		"E9") > 0);
die unless(stralnumcmp("10E",		"9E") > 0);
die unless(stralnumcmp("1.10",		"1.9") > 0);
die unless(stralnumcmp("aa11",		"11bba") > 0);
die unless(stralnumcmp("aaaa",		"aaaa") == 0);
die unless(stralnumcmp("010",		"8") > 0);	# not a octal
die unless(stralnumcmp("10000",		"010000") < 0);	# longer is bigger
die unless(stralnumcmp("010000",	"10000") > 0);	# longer is bigger
die unless(stralnumcmp("!11",		"aa") < 0);
die unless(stralnumcmp("!11",		"11") < 0);
die unless(stralnumcmp("1.0-beta1",	"1.0-beta1p1") < 0);
