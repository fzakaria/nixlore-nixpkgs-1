From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 11:19:30 +0000
Message-ID: <401737.c3069105782@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069105782
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested building again, and it's actually still intermittent here. It fails on a single machine out of three I tested on, although the failures are locally-consistent.

I'm receiving the same error as in the original message. I'm building on the nixpkgs master. Here's the build log:

$ nix log /nix/store/ryh8x9xk6zg8vfjyan7cb8gdakn2vnnd-perl5.40.0-SpamAssassin-4.0.1.drv:
<pre>`
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mxf6rn9wzpyk3lym54pxh0b9wls3l1hf-Mail-SpamAssassin-4.0.1.tar.bz2
source root is Mail-SpamAssassin-4.0.1
setting SOURCE_DATE_EPOCH to timestamp 1711428865 of file "Mail-SpamAssassin-4.0.1/META.yml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/nrk88vrhfk265xqk4l9g65sc8xmn576g-satest-no-clean-path.patch
patching file t/SATest.pm
applying patch /nix/store/dq1nkdjpin6a58q5zay190kzllwdkyv1-sa_compile-use-perl5lib.patch
patching file t/sa_compile.t
Hunk #1 succeeded at 42 (offset 2 lines).
Hunk #2 succeeded at 88 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching ./build/mkrules...
patching ./build/convert_pods_to_doc...
patching ./build/sha512sum.pl...
patching ./build/check_dependencies...
patching ./build/parse-rules-for-masses...
patching ./build/sha256sum.pl...
patching ./build/preprocessor...
patching ./build/get_version...
patching ./spamd-apache2/bin/Spamd...
patching ./spamd-apache2/bin/Bench-spamd.pl...
patching ./spamd-apache2/bin/apache-spamd.pl...
patching ./spamd-apache2/t/TEST.PL...
patching ./spamd-apache2/t/30run.t...
patching ./spamd-apache2/Makefile.PL...
patching ./sa-update.raw...
patching ./sa-learn.raw...
patching ./sa-check_spamd.raw...
patching ./spamd/suse-ancient-rc-script.sh...
patching ./spamd/spamd.raw...
patching ./spamd/netbsd-rc-script.sh...
patching ./spamd/redhat-rc-script.sh...
patching ./spamd/solaris-rc-script.sh...
patching ./spamd/OSXStartup/SAspamd...
patching ./spamd/slackware-rc-script.sh...
patching ./t/sa_compile.t...
patching ./t/sa_compile.t.orig...
patching ./t/spamd_hup.t...
patching ./t/priorities_welcome_block.t...
patching ./t/reportheader.t...
patching ./t/date.t...
patching ./t/autolearn_force.t...
patching ./t/phishing.t...
patching ./t/cross_user_config_leak.t...
patching ./t/perlcritic.t...
patching ./t/debug.t...
patching ./t/spamd_client.t...
patching ./t/spamc_H.t...
patching ./t/trust_path.t...
patching ./t/db_awl_path.t...
patching ./t/spamd_maxsize.t...
patching ./t/spamd_sql_prefs.t...
patching ./t/relative_scores.t...
patching ./t/whitelist_to.t...
patching ./t/metadata.t...
patching ./t/SATest.pl...
patching ./t/sa_awl_welcome_block.t...
patching ./t/get_headers.t...
patching ./t/plugin.t...
patching ./t/timeout.t...
patching ./t/text_bad_ctype.t...
patching ./t/bayesdbm_flock.t...
patching ./t/uri.t...
patching ./t/spamd_stop.t...
patching ./t/spamc_optC.t...
patching ./t/spamd_ssl_z.t...
patching ./t/spamc_x_E_R.t...
patching ./t/whitelist_from.t...
patching ./t/header.t...
patching ./t/html_utf8.t...
patching ./t/basic_lint.t...
patching ./t/sa_txrep_welcomelist_out.t...
patching ./t/root_spamd.t...
patching ./t/spamd_unix.t...
patching ./t/welcomelist_from.t...
patching ./t/spamc_y.t...
patching ./t/razor2.t...
patching ./t/welcomelist_subject.t...
patching ./t/regexp_named_capture.t...
patching ./t/root_spamd_tell.t...
patching ./t/autolearn_force_fail.t...
patching ./t/relaycountry.t...
patching ./t/autolearn.t...
patching ./t/prefs_include.t...
patching ./t/recursion.t...
patching ./t/sql_based_whitelist.t...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./t/data/geodb/create_ipcc.sh...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./t/hashbl.t...
patching ./t/db_based_whitelist_ips.t...
patching ./t/priorities.t...
patching ./t/plugin_file.t...
patching ./t/re_base_extraction.t...
patching ./t/config_text.t...
patching ./t/root_spamd_tell_x_paranoid.t...
patching ./t/whitelist_subject.t...
patching ./t/perlcritic.pl...
patching ./t/lint_nocreate_prefs.t...
patching ./t/local_tests_only.t...
patching ./t/spamc_c.t...
patching ./t/cpp_comments_in_spamc.t...
patching ./t/plugin_priorities.t...
patching ./t/spf.t...
patching ./t/utf8.t...
patching ./t/sa_awl.t...
patching ./t/spamd_kill_restart.t...
patching ./t/root_spamd_tell_x.t...
patching ./t/gtube.t...
patching ./t/strip2.t...
patching ./t/uribl_domains_only.t...
patching ./t/stripmarkup.t...
patching ./t/rule_multiple.t...
patching ./t/uridetail.t...
patching ./t/askdns.t...
patching ./t/extracttext.t...
patching ./t/freemail_welcome_block.t...
patching ./t/cidrs.t...
patching ./t/sql_based_welcomelist.t...
patching ./t/mkrules_else.t...
patching ./t/wlbl_uri.t...
patching ./t/freemail.t...
patching ./t/header_utf8.t...
patching ./t/urilocalbl.t...
patching ./t/dnsbl_sc_meta.t...
patching ./t/util_wrap.t...
patching ./t/basic_obj_api.t...
patching ./t/spamd_maxchildren.t...
patching ./t/root_spamd_u_dcc.t...
patching ./t/pyzor.t...
patching ./t/strip_no_subject.t...
patching ./t/spamd_prefork_stress_2.t...
patching ./t/rule_names.t...
patching ./t/desc_wrap.t...
patching ./t/spamd_prefork_stress.t...
patching ./t/db_awl_perms_welcome_block.t...
patching ./t/basic_lint_without_sandbox.t...
patching ./t/spamd_allow_user_rules.t...
patching ./t/spamd_protocol_10.t...
patching ./t/html_colors.t...
patching ./t/whitelist_addrs.t...
patching ./t/dmarc.t...
patching ./t/uri_list.t...
patching ./t/spamd_symbols.t...
patching ./t/html_visibility.t...
patching ./t/stop_always_matching_regexps.t...
patching ./t/ip_addrs.t...
patching ./t/spamc.t...
patching ./t/mkrules.t...
patching ./t/basic_meta.t...
patching ./t/spamc_headers.t...
patching ./t/idn_dots.t...
patching ./t/shortcircuit.t...
patching ./t/root_spamd_tell_paranoid.t...
patching ./t/spamc_B.t...
patching ./t/bayesbdb.t...
patching ./t/spamc_optL.t...
patching ./t/spamd_unix_and_tcp.t...
patching ./t/config_tree_recurse.t...
patching ./t/db_based_whitelist.t...
patching ./t/root_spamd_virtual.t...
patching ./t/spamd_report.t...
patching ./t/spamd_port.t...
patching ./t/recips.t...
patching ./t/all_modules.t...
patching ./t/spamd_syslog.t...
patching ./t/dcc.t...
patching ./t/podchecker.t...
patching ./t/authres.t...
patching ./t/lang_lint.t...
patching ./t/bayessql.t...
patching ./t/spamc_x_e.t...
patching ./t/tainted_msg.t...
patching ./t/rule_types.t...
patching ./t/spamc_E.t...
patching ./t/db_awl_perms.t...
patching ./t/spamc_bug6176.t...
patching ./t/bayessdbm_seen_delete.t...
patching ./t/basic_lint_without_plugins.t...
patching ./t/bayessdbm.t...
patching ./t/spamd_plugin.t...
patching ./t/spamd_kill_restart_rr.t...
patching ./t/memory_cycles.t...
patching ./t/arc.t...
patching ./t/sa_check_spamd.t...
patching ./t/uribl_ips_only.t...
patching ./t/if_else.t...
patching ./t/spamd_utf8.t...
patching ./t/welcomelist_addrs.t...
patching ./t/dkim.t...
patching ./t/body_mod.t...
patching ./t/spamd_prefork_stress_3.t...
patching ./t/sha1.t...
patching ./t/get_all_headers.t...
patching ./t/spamd_ssl.t...
patching ./t/spamd_prefork_stress_4.t...
patching ./t/db_based_welcomelist_ips.t...
patching ./t/spamc_l.t...
patching ./t/mimeparse.t...
patching ./t/missing_hb_separator.t...
patching ./t/blocklist_autolearn.t...
patching ./t/sa_txrep.t...
patching ./t/recreate.t...
patching ./t/uri_text.t...
patching ./t/decodeshorturl.t...
patching ./t/basic_meta2.t...
patching ./t/if_can.t...
patching ./t/spamd_parallel.t...
patching ./t/shortcircuit_before_dns.t...
patching ./t/spamd.t...
patching ./t/uri_html.t...
patching ./t/uribl_all_types.t...
patching ./t/uribl.t...
patching ./t/blacklist_autolearn.t...
patching ./t/dnsbl_subtests.t...
patching ./t/config_errs.t...
patching ./t/spamc_z.t...
patching ./t/html_obfu.t...
patching ./t/mimeheader.t...
patching ./t/ifversion.t...
patching ./t/enable_compat.t...
patching ./t/regexp_valid.t...
patching ./t/spam.t...
patching ./t/spf_welcome_block.t...
patching ./t/spamc_c_stdout_closed.t...
patching ./t/dnsplatform.t...
patching ./t/reuse.t...
patching ./t/root_spamd_x_u.t...
patching ./t/report_safe.t...
patching ./t/reportheader_8bit.t...
patching ./t/body_str.t...
patching ./t/spamd_ssl_accept_fail.t...
patching ./t/spamc_cf.t...
patching ./t/spamd_user_rules_leak.t...
patching ./t/sa_txrep_sql.t...
patching ./t/check_implemented.t...
patching ./t/lang_pl_tests.t...
patching ./t/spamd_whitelist_leak.t...
patching ./t/rcvd_parser.t...
patching ./t/olevbmacro.t...
patching ./t/uri_saferedirect.t...
patching ./t/bayesdbm.t...
patching ./t/originating_ip_hdr.t...
patching ./t/spamd_report_ifspam.t...
patching ./t/line_endings.t...
patching ./t/spamd_ldap.t...
patching ./t/fromnamespoof.t...
patching ./t/pdfinfo.t...
patching ./t/basic_lint_net.t...
patching ./t/root_spamd_u.t...
patching ./t/db_awl_path_welcome_block.t...
patching ./t/root_spamd_x.t...
patching ./t/db_based_welcomelist.t...
patching ./t/dnsbl.t...
patching ./t/welcomelist_to.t...
patching ./t/nonspam.t...
patching ./t/spamd_welcomelist_leak.t...
patching ./t/root_spamd_x_paranoid.t...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./sa-awl.raw...
patching ./sa-compile.raw...
patching ./Makefile.PL...
patching ./spamassassin.raw...
patching ./spamc/configure.pl...
patching ./spamc/configure...
patching ./spamc/version.h.pl...
What email address or URL should be used in the suspected-spam report
text for users who want more information on your filter installation?
(In particular, ISPs should change this to a local Postmaster contact)
default text: [the administrator of that system] the administrator of that system

NOTE: settings for "make test" are now controlled using "t/config.dist".
See that file if you wish to customize what tests are run, and how.

checking module dependencies and their versions...

***************************************************************************
NOTE: the optional Net::LibIDN module is not installed.

  Provides mapping between Internationalized Domain Names (IDN) in
  Unicode and ASCII-compatible encoding (ACE) for use in DNS and comparisions.
  The module is optional, but without it Unicode IDN names found in mail will
  not be suitable for DNS queries and welcome/blocklisting.

***************************************************************************
NOTE: the optional IP::Country::DB_File module is not installed.

  Used by the RelayCountry plugin (not enabled by default) to
  determine the domain country codes of each relay in the path of an email.
  Also used by the URILocalBL plugin (not enabled by default) to provide
  Country code based filtering.

***************************************************************************
NOTE: the optional IO::Socket::INET6 module is not installed.

  This module is a deprecated alternative to IO::Socket::IP.
  Spamd, as well some underlying modules, will fall back to using
  IO::Socket::INET6 if IO::Socket::IP is unavailable. One or the other
  module is required to support IPv6 (e.g. in spamd/spamc protocol,
  for DNS lookups or in plugins like DCC). Some plugins or underlying
  modules may still require IO::Socket::INET6 for IPv6 support even
  if IO::Socket::IP is available.

***************************************************************************
NOTE: the optional Net::Patricia module is not installed,
minimum required version is 1.16.

  If this module is available, it will be used for IP address
  lookups in tables internal_networks, trusted_networks, msa_networks and
  uri_local_cidr.  Recommended when a number of entries in these tables is
  large, i.e.  in hundreds or thousands.  However, in case of overlapping
  (or conflicting) networks in these tables, lookup results may differ as
  Net::Patricia finds a tightest-matching entry, while a sequential
  NetAddr::IP search finds a first-matching entry.  So when overlapping
  network ranges are given, specifying more specific subnets (longest
  netmask) first, followed by wider subnets ensures predictable results.

***************************************************************************
NOTE: the optional BSD::Resource module is not installed.

  BSD::Resource provides BSD process resource limit and priority
  functions.  It is used by the optional ResourceLimits Plugin.

***************************************************************************
NOTE: the optional IO::String module is not installed.

  IO::String emulates file interface for in-core strings.
  It is used by the optional OLEVBMacro Plugin.

***************************************************************************
NOTE: the optional Devel::Cycle module is not installed.

  Devel::Cycle is used in make test in tests that will be harmelessly
  skipped if it is not available

checking binary dependencies and their versions...

***************************************************************************
NOTE: the optional gpg binary is not installed,
recommended version is 1.0.6 or higher.

  The "sa-update" program requires this executable to verify
  encryption signatures.  It is not recommended, but you can use
  "sa-update" with the --no-gpg to skip the verification.

***************************************************************************
NOTE: the optional wget binary is not installed,
recommended version is 1.8.2 or higher.

   Sa-update will use curl, wget or fetch to download updates.
   Because perl module LWP does not support IPv6, sa-update as of
   3.4.0 will use these standard programs to download rule updates
   leaving LWP as a fallback if none of the programs are found.

   *IMPORTANT NOTE*: You only need one of these programs
       It's only a concern if you are warned about all 3
       i.e. (curl, wget & fetch) missing

dependency check complete...

optional module missing: Net::LibIDN
optional module missing: IP::Country::DB_File
optional module missing: IO::Socket::INET6
optional module missing: Net::Patricia
optional module missing: BSD::Resource
optional module missing: IO::String
optional module missing: Devel::Cycle
optional binary missing or nonfunctional: gpg
optional binary missing or nonfunctional: wget

warning: some functionality may not be available,
please read the above report before continuing!

Checking if your kit is complete...
Looks good
Warning: prerequisite Perl::Critic::Policy::Perlsecret 0 not found.
Warning: prerequisite Perl::Critic::Policy::TestingAndDebugging::ProhibitNoStrict 0 not found.
'LOCALSTATEDIR' is not a known MakeMaker parameter name.
'SYSCONFDIR' is not a known MakeMaker parameter name.
Generating a Unix-style Makefile
Writing Makefile for Mail::SpamAssassin
Writing MYMETA.yml and MYMETA.json
Makefile written by ExtUtils::MakeMaker 7.70
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash PERL_BIN=/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl ENABLE_SSL=yes
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locales.pm >blib/lib/Mail/SpamAssassin/Locales.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin.pm >blib/lib/Mail/SpamAssassin.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes.pm >blib/lib/Mail/SpamAssassin/Bayes.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/UnixNFSSafe.pm >blib/lib/Mail/SpamAssassin/Locker/UnixNFSSafe.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/Flock.pm >blib/lib/Mail/SpamAssassin/Locker/Flock.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/DBM.pm >blib/lib/Mail/SpamAssassin/BayesStore/DBM.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Constants.pm >blib/lib/Mail/SpamAssassin/Constants.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AsyncLoop.pm >blib/lib/Mail/SpamAssassin/AsyncLoop.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes/CombineNaiveBayes.pm >blib/lib/Mail/SpamAssassin/Bayes/CombineNaiveBayes.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/GeoDB.pm >blib/lib/Mail/SpamAssassin/GeoDB.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/SDBM.pm >blib/lib/Mail/SpamAssassin/BayesStore/SDBM.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore.pm >blib/lib/Mail/SpamAssassin/BayesStore.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/PgSQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/PgSQL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/Redis.pm >blib/lib/Mail/SpamAssassin/BayesStore/Redis.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker.pm >blib/lib/Mail/SpamAssassin/Locker.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AICache.pm >blib/lib/Mail/SpamAssassin/AICache.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/HTML.pm >blib/lib/Mail/SpamAssassin/HTML.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/ArchiveIterator.pm >blib/lib/Mail/SpamAssassin/ArchiveIterator.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/DnsResolver.pm >blib/lib/Mail/SpamAssassin/DnsResolver.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/BDB.pm >blib/lib/Mail/SpamAssassin/BayesStore/BDB.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes/CombineChi.pm >blib/lib/Mail/SpamAssassin/Bayes/CombineChi.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/SQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/SQL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf.pm >blib/lib/Mail/SpamAssassin/Conf.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/MySQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/MySQL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/DBBasedAddrList.pm >blib/lib/Mail/SpamAssassin/DBBasedAddrList.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/SQL.pm >blib/lib/Mail/SpamAssassin/Conf/SQL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/Parser.pm >blib/lib/Mail/SpamAssassin/Conf/Parser.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/LDAP.pm >blib/lib/Mail/SpamAssassin/Conf/LDAP.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Dns.pm >blib/lib/Mail/SpamAssassin/Dns.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AutoWelcomelist.pm >blib/lib/Mail/SpamAssassin/AutoWelcomelist.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Client.pm >blib/lib/Mail/SpamAssassin/Client.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DMARC.pm >blib/lib/Mail/SpamAssassin/Plugin/DMARC.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ASN.pm >blib/lib/Mail/SpamAssassin/Plugin/ASN.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AuthRes.pm >blib/lib/Mail/SpamAssassin/Plugin/AuthRes.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PerMsgStatus.pm >blib/lib/Mail/SpamAssassin/PerMsgStatus.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger.pm >blib/lib/Mail/SpamAssassin/Logger.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/Stderr.pm >blib/lib/Mail/SpamAssassin/Logger/Stderr.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/Syslog.pm >blib/lib/Mail/SpamAssassin/Logger/Syslog.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin.pm >blib/lib/Mail/SpamAssassin/Plugin.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PerMsgLearner.pm >blib/lib/Mail/SpamAssassin/PerMsgLearner.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/NetSet.pm >blib/lib/Mail/SpamAssassin/NetSet.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/Win32.pm >blib/lib/Mail/SpamAssassin/Locker/Win32.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/File.pm >blib/lib/Mail/SpamAssassin/Logger/File.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PersistentAddrList.pm >blib/lib/Mail/SpamAssassin/PersistentAddrList.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Bayes.pm >blib/lib/Mail/SpamAssassin/Plugin/Bayes.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/BodyEval.pm >blib/lib/Mail/SpamAssassin/Plugin/BodyEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Metadata.pm >blib/lib/Mail/SpamAssassin/Message/Metadata.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AskDNS.pm >blib/lib/Mail/SpamAssassin/Plugin/AskDNS.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Node.pm >blib/lib/Mail/SpamAssassin/Message/Node.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DCC.pm >blib/lib/Mail/SpamAssassin/Plugin/DCC.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Metadata/Received.pm >blib/lib/Mail/SpamAssassin/Message/Metadata/Received.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AWL.pm >blib/lib/Mail/SpamAssassin/Plugin/AWL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Check.pm >blib/lib/Mail/SpamAssassin/Plugin/Check.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AutoLearnThreshold.pm >blib/lib/Mail/SpamAssassin/Plugin/AutoLearnThreshold.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AntiVirus.pm >blib/lib/Mail/SpamAssassin/Plugin/AntiVirus.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DKIM.pm >blib/lib/Mail/SpamAssassin/Plugin/DKIM.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/MailingList.pm >blib/lib/Mail/SpamAssassin/MailingList.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AccessDB.pm >blib/lib/Mail/SpamAssassin/Plugin/AccessDB.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message.pm >blib/lib/Mail/SpamAssassin/Message.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/BodyRuleBaseExtractor.pm >blib/lib/Mail/SpamAssassin/Plugin/BodyRuleBaseExtractor.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/FreeMail.pm >blib/lib/Mail/SpamAssassin/Plugin/FreeMail.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/PDFInfo.pm >blib/lib/Mail/SpamAssassin/Plugin/PDFInfo.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ResourceLimits.pm >blib/lib/Mail/SpamAssassin/Plugin/ResourceLimits.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/MIMEHeader.pm >blib/lib/Mail/SpamAssassin/Plugin/MIMEHeader.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/RelayEval.pm >blib/lib/Mail/SpamAssassin/Plugin/RelayEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ReplaceTags.pm >blib/lib/Mail/SpamAssassin/Plugin/ReplaceTags.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HashBL.pm >blib/lib/Mail/SpamAssassin/Plugin/HashBL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/PhishTag.pm >blib/lib/Mail/SpamAssassin/Plugin/PhishTag.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Pyzor.pm >blib/lib/Mail/SpamAssassin/Plugin/Pyzor.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HTTPSMismatch.pm >blib/lib/Mail/SpamAssassin/Plugin/HTTPSMismatch.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HeaderEval.pm >blib/lib/Mail/SpamAssassin/Plugin/HeaderEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Reuse.pm >blib/lib/Mail/SpamAssassin/Plugin/Reuse.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/OneLineBodyRuleType.pm >blib/lib/Mail/SpamAssassin/Plugin/OneLineBodyRuleType.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DecodeShortURLs.pm >blib/lib/Mail/SpamAssassin/Plugin/DecodeShortURLs.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ImageInfo.pm >blib/lib/Mail/SpamAssassin/Plugin/ImageInfo.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Rule2XSBody.pm >blib/lib/Mail/SpamAssassin/Plugin/Rule2XSBody.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Phishing.pm >blib/lib/Mail/SpamAssassin/Plugin/Phishing.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DNSEval.pm >blib/lib/Mail/SpamAssassin/Plugin/DNSEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/OLEVBMacro.pm >blib/lib/Mail/SpamAssassin/Plugin/OLEVBMacro.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ExtractText.pm >blib/lib/Mail/SpamAssassin/Plugin/ExtractText.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/MIMEEval.pm >blib/lib/Mail/SpamAssassin/Plugin/MIMEEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/RelayCountry.pm >blib/lib/Mail/SpamAssassin/Plugin/RelayCountry.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Shortcircuit.pm >blib/lib/Mail/SpamAssassin/Plugin/Shortcircuit.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/SPF.pm >blib/lib/Mail/SpamAssassin/Plugin/SPF.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Razor2.pm >blib/lib/Mail/SpamAssassin/Plugin/Razor2.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/SpamCop.pm >blib/lib/Mail/SpamAssassin/Plugin/SpamCop.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HTMLEval.pm >blib/lib/Mail/SpamAssassin/Plugin/HTMLEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/FromNameSpoof.pm >blib/lib/Mail/SpamAssassin/Plugin/FromNameSpoof.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/DependencyInfo.pm >blib/lib/Mail/SpamAssassin/Util/DependencyInfo.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/WelcomeListSubject.pm >blib/lib/Mail/SpamAssassin/Plugin/WelcomeListSubject.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/ScopedTimer.pm >blib/lib/Mail/SpamAssassin/Util/ScopedTimer.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PluginHandler.pm >blib/lib/Mail/SpamAssassin/PluginHandler.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Timeout.pm >blib/lib/Mail/SpamAssassin/Timeout.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/Progress.pm >blib/lib/Mail/SpamAssassin/Util/Progress.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SpamdForkScaling.pm >blib/lib/Mail/SpamAssassin/SpamdForkScaling.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIEval.pm >blib/lib/Mail/SpamAssassin/Plugin/URIEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/TinyRedis.pm >blib/lib/Mail/SpamAssassin/Util/TinyRedis.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/TxRep.pm >blib/lib/Mail/SpamAssassin/Plugin/TxRep.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SQLBasedAddrList.pm >blib/lib/Mail/SpamAssassin/SQLBasedAddrList.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/VBounce.pm >blib/lib/Mail/SpamAssassin/Plugin/VBounce.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/TextCat.pm >blib/lib/Mail/SpamAssassin/Plugin/TextCat.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest/StripHtml.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest/StripHtml.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SubProcBackChannel.pm >blib/lib/Mail/SpamAssassin/SubProcBackChannel.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Client.pm >blib/lib/Mail/SpamAssassin/Pyzor/Client.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/RegistryBoundaries.pm >blib/lib/Mail/SpamAssassin/RegistryBoundaries.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/TieOneStringHash.pm >blib/lib/Mail/SpamAssassin/Util/TieOneStringHash.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest/Pieces.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest/Pieces.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/WLBLEval.pm >blib/lib/Mail/SpamAssassin/Plugin/WLBLEval.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Test.pm >blib/lib/Mail/SpamAssassin/Plugin/Test.pm
cp lib/spamassassin-run.pod blib/lib/spamassassin-run.pod
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor.pm >blib/lib/Mail/SpamAssassin/Pyzor.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URILocalBL.pm >blib/lib/Mail/SpamAssassin/Plugin/URILocalBL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIDNSBL.pm >blib/lib/Mail/SpamAssassin/Plugin/URIDNSBL.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util.pm >blib/lib/Mail/SpamAssassin/Util.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIDetail.pm >blib/lib/Mail/SpamAssassin/Plugin/URIDetail.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Reporter.pm >blib/lib/Mail/SpamAssassin/Reporter.pm
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-awl.raw -osa-awl
cp sa-awl blib/script/sa-awl
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-awl
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-check_spamd.raw -osa-check_spamd
cp sa-check_spamd blib/script/sa-check_spamd
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-check_spamd
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-compile.raw -osa-compile
cp sa-compile blib/script/sa-compile
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-compile
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-learn.raw -osa-learn
cp sa-learn blib/script/sa-learn
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-learn
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" build/mkrules --exit_on_no_src --src rulesrc --out rules --manifest MANIFEST --manifestskip MANIFEST.SKIP
no source directory found: exiting
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-update.raw -osa-update
cp sa-update blib/script/sa-update
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-update
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -ispamassassin.raw -ospamassassin
cp spamassassin blib/script/spamassassin
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamassassin
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl spamc/configure.pl --prefix="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" --sysconfdir="/etc/mail/spamassassin" --datadir="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" --enable-ssl="yes"
cd spamc
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl version.h.pl
version.h.pl: creating version.h
./configure --prefix=/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1 --sysconfdir=/etc/mail/spamassassin --datadir=/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin --enable-ssl=yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for grep that handles long lines and -e... /nix/store/949qw4342ffgiblqqj8cd9s9jhmiwj4r-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/949qw4342ffgiblqqj8cd9s9jhmiwj4r-gnugrep-3.12/bin/grep -E
checking for sys/time.h... yes
checking for syslog.h... yes
checking for unistd.h... (cached) yes
checking for errno.h... yes
checking for sys/errno.h... yes
checking for time.h... yes
checking for sysexits.h... yes
checking for sys/socket.h... yes
checking for netdb.h... yes
checking for netinet/in.h... yes
checking for pwd.h... yes
checking for signal.h... yes
checking for openssl/crypto.h... yes
checking for zlib.h... yes
checking for an ANSI C-conforming const... yes
checking for off_t... yes
checking for pid_t... yes
checking how to run the C preprocessor... gcc -E
checking for uid_t in sys/types.h... yes
checking for size_t... yes
checking for SHUT_RD... yes
checking for socket in -lsocket... no
checking for CRYPTO_malloc in -lcrypto... yes
checking for SSL_CTX_free in -lssl... yes
checking for connect in -linet... no
checking for t_accept in -lnsl... no
checking for deflate in -lz... yes
checking for dlopen in -ldl... yes
checking for socket... yes
checking for strdup... yes
checking for strtod... yes
checking for strtol... yes
checking for snprintf... yes
checking for shutdown... yes
checking for h_errno... yes
checking for in_addr_t... yes
checking for INADDR_NONE... yes
checking for EX__MAX... yes
checking for EAI_ADDRFAMILY... no
checking for EAI_SYSTEM... (cached) no
checking for EAI_NODATA... (cached) no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating spamc.h
config.status: creating config.h
make -f spamc/Makefile spamc/spamc
make[1]: Entering directory '/build/Mail-SpamAssassin-4.0.1'
gcc -DSPAMC_SSL -g -O2 spamc/spamc.c spamc/getopt.c spamc/libspamc.c spamc/utils.c \
	-o spamc/spamc  -lssl -lcrypto  -ldl -lz
[01m[Kspamc/libspamc.c:[m[K In function '[01m[Klibspamc_log[m[K':
[01m[Kspamc/libspamc.c:2384:16:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 2384 |         (void) [01;35m[Kwrite (2, buf, len)[m[K;
      |                [01;35m[K^~~~~~~~~~~~~~~~~~~[m[K
make[1]: Leaving directory '/build/Mail-SpamAssassin-4.0.1'
cp spamc/spamc blib/script/spamc
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamc
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -ispamd/spamd.raw -ospamd/spamd
cp spamd/spamd blib/script/spamd
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamd
Manifying 9 pod documents
Manifying 28 pod documents
Manifying 25 pod documents
Manifying 25 pod documents
Manifying 10 pod documents
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
substituteStream() in derivation perl5.40.0-SpamAssassin-4.0.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 't/spamc_x_e.t')
check flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash PERL_BIN=/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl ENABLE_SSL=yes VERBOSE=y TEST_FILES=\$\(shell\ find\ t\ -name\ \*.t\ -not\ -name\ spamd_ssl_accept_fail.t\) test
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" build/mkrules --exit_on_no_src --src rulesrc --out rules --manifest MANIFEST --manifestskip MANIFEST.SKIP
no source directory found: exiting
/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/271bpc1l108h9sbjprq3fw8fn9v3iwfv-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-update.raw -osa-update
cp sa-update blib/script/sa-update
"/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-update
PERL_DL_NONLAZY=1 "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/root_spamd_x_paranoid.t t/spamd_welcomelist_leak.t t/nonspam.t t/welcomelist_to.t t/dnsbl.t t/db_based_welcomelist.t t/root_spamd_x.t t/db_awl_path_welcome_block.t t/root_spamd_u.t t/basic_lint_net.t t/pdfinfo.t t/fromnamespoof.t t/spamd_ldap.t t/line_endings.t t/spamd_report_ifspam.t t/originating_ip_hdr.t t/bayesdbm.t t/uri_saferedirect.t t/olevbmacro.t t/rcvd_parser.t t/spamd_whitelist_leak.t t/lang_pl_tests.t t/check_implemented.t t/sa_txrep_sql.t t/spamd_user_rules_leak.t t/spamc_cf.t t/body_str.t t/reportheader_8bit.t t/report_safe.t t/root_spamd_x_u.t t/reuse.t t/dnsplatform.t t/spamc_c_stdout_closed.t t/spf_welcome_block.t t/spam.t t/regexp_valid.t t/enable_compat.t t/ifversion.t t/mimeheader.t t/html_obfu.t t/spamc_z.t t/config_errs.t t/dnsbl_subtests.t t/blacklist_autolearn.t t/uribl.t t/uribl_all_types.t t/uri_html.t t/spamd.t t/shortcircuit_before_dns.t t/spamd_parallel.t t/if_can.t t/basic_meta2.t t/decodeshorturl.t t/uri_text.t t/recreate.t t/sa_txrep.t t/blocklist_autolearn.t t/missing_hb_separator.t t/mimeparse.t t/spamc_l.t t/db_based_welcomelist_ips.t t/spamd_prefork_stress_4.t t/spamd_ssl.t t/get_all_headers.t t/sha1.t t/spamd_prefork_stress_3.t t/body_mod.t t/dkim.t t/welcomelist_addrs.t t/spamd_utf8.t t/if_else.t t/uribl_ips_only.t t/sa_check_spamd.t t/arc.t t/memory_cycles.t t/spamd_kill_restart_rr.t t/spamd_plugin.t t/bayessdbm.t t/basic_lint_without_plugins.t t/bayessdbm_seen_delete.t t/spamc_bug6176.t t/db_awl_perms.t t/spamc_E.t t/rule_types.t t/tainted_msg.t t/spamc_x_e.t t/bayessql.t t/lang_lint.t t/authres.t t/podchecker.t t/dcc.t t/spamd_syslog.t t/all_modules.t t/recips.t t/spamd_port.t t/spamd_report.t t/root_spamd_virtual.t t/db_based_whitelist.t t/config_tree_recurse.t t/spamd_unix_and_tcp.t t/spamc_optL.t t/bayesbdb.t t/spamc_B.t t/root_spamd_tell_paranoid.t t/shortcircuit.t t/idn_dots.t t/spamc_headers.t t/basic_meta.t t/mkrules.t t/spamc.t t/ip_addrs.t t/stop_always_matching_regexps.t t/html_visibility.t t/spamd_symbols.t t/uri_list.t t/dmarc.t t/whitelist_addrs.t t/html_colors.t t/spamd_protocol_10.t t/spamd_allow_user_rules.t t/basic_lint_without_sandbox.t t/db_awl_perms_welcome_block.t t/spamd_prefork_stress.t t/desc_wrap.t t/rule_names.t t/spamd_prefork_stress_2.t t/strip_no_subject.t t/pyzor.t t/root_spamd_u_dcc.t t/spamd_maxchildren.t t/basic_obj_api.t t/util_wrap.t t/dnsbl_sc_meta.t t/urilocalbl.t t/header_utf8.t t/freemail.t t/wlbl_uri.t t/mkrules_else.t t/sql_based_welcomelist.t t/cidrs.t t/freemail_welcome_block.t t/extracttext.t t/askdns.t t/uridetail.t t/rule_multiple.t t/stripmarkup.t t/uribl_domains_only.t t/strip2.t t/gtube.t t/root_spamd_tell_x.t t/spamd_kill_restart.t t/sa_awl.t t/utf8.t t/spf.t t/plugin_priorities.t t/cpp_comments_in_spamc.t t/spamc_c.t t/local_tests_only.t t/lint_nocreate_prefs.t t/whitelist_subject.t t/root_spamd_tell_x_paranoid.t t/config_text.t t/re_base_extraction.t t/plugin_file.t t/priorities.t t/db_based_whitelist_ips.t t/hashbl.t t/sql_based_whitelist.t t/recursion.t t/prefs_include.t t/autolearn.t t/relaycountry.t t/autolearn_force_fail.t t/root_spamd_tell.t t/regexp_named_capture.t t/welcomelist_subject.t t/razor2.t t/spamc_y.t t/welcomelist_from.t t/spamd_unix.t t/root_spamd.t t/sa_txrep_welcomelist_out.t t/basic_lint.t t/html_utf8.t t/header.t t/whitelist_from.t t/spamc_x_E_R.t t/spamd_ssl_z.t t/spamc_optC.t t/spamd_stop.t t/uri.t t/bayesdbm_flock.t t/text_bad_ctype.t t/timeout.t t/plugin.t t/get_headers.t t/sa_awl_welcome_block.t t/metadata.t t/whitelist_to.t t/relative_scores.t t/spamd_sql_prefs.t t/spamd_maxsize.t t/db_awl_path.t t/trust_path.t t/spamc_H.t t/spamd_client.t t/debug.t t/perlcritic.t t/cross_user_config_leak.t t/phishing.t t/autolearn_force.t t/date.t t/reportheader.t t/priorities_welcome_block.t t/spamd_hup.t t/sa_compile.t

t/basic_lint_net.t ................ skipped: Net tests disabled

===(       0;0  0/6  0/2  0/?  0/?  0/?  0/?  0/?  0/?  0/?  0/?... )===
===(       1;0  0/6  0/2  1/4  0/?  0/?  0/?  0/?  0/?  0/?  0/?... )===

t/basic_lint_without_plugins.t .... ok

===(       4;0  0/6  0/2  0/?  0/?  0/?  0/?  0/?  0/?  0/?  0/?... )===
===(       5;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===

t/uribl.t ......................... skipped: Net tests disabled

===(       5;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===
===(       6;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===

t/html_visibility.t ............... ok

===(      23;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===

t/uribl_all_types.t ............... skipped: Net tests disabled

===(      23;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===

t/uribl_domains_only.t ............ skipped: Net tests disabled

===(      23;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===
===(      24;0  0/6  0/2  1/3  0/?    0/120  0/4   1/28  0/9  0/... )===

t/html_colors.t ................... ok

===(      51;0  0/6  0/2  1/3  0/?    0/120  0/4  0/9  0/2   0/1... )===

t/uribl_ips_only.t ................ skipped: Net tests disabled

===(      51;0  0/6  0/2  1/3  0/2    0/120  0/4  0/9  0/2   0/1... )===

t/urilocalbl.t .................... skipped: Net tests disabled

===(      51;0  0/6  0/2  1/3  0/2    0/120  0/4  0/9  0/2   0/1... )===
===(      52;0  0/6  0/2  1/3  0/2    0/120  1/4  0/9  0/2   0/1... )===
===(      53;0  0/6  0/2  1/3  1/2    0/120  1/4  0/9  0/2   0/1... )===

t/basic_meta.t .................... ok

===(      57;0  0/6  0/2  1/3    0/120  4/4  0/9  0/2   0/18   0... )===

t/basic_obj_api.t ................. ok

===(      57;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18   0/33  ... )===
===(      58;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18   0/33  ... )===
===(      59;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18   1/33  ... )===
===(      75;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18  16/33  ... )===

t/uri_html.t ...................... ok

===(      87;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18  27/33  ... )===

t/mimeparse.t ..................... ok

===(      93;0  0/6  0/2  1/3    0/120  0/9  0/2   0/18    0/111... )===
===(      94;0  0/6  0/2  1/3    0/120  1/9  0/2   0/18    0/111... )===

t/html_obfu.t ..................... ok

===(     102;0  0/6  0/2  1/3    0/120  0/2   0/18    0/111   1/... )===
===(     103;0  0/6  0/2  1/3    0/120  0/2   0/18    0/111   1/... )===
===(     143;0  1/6  0/2  1/3    0/120  0/2   0/18    0/111   1/... )===

t/all_modules.t ................... ok

===(     215;0  0/2  1/3    0/120  0/2   0/18    0/111   1/12  0... )===
===(     271;0  0/2  1/3    0/120  0/2   1/18    0/111   1/12  0... )===

t/uri_text.t ...................... ok

===(     278;0  0/2  1/3    0/120  0/2   2/18    0/111   1/12  0... )===

t/mimeheader.t .................... ok

===(     294;0  0/2  1/3    0/120  0/2    0/111   1/12  0/2  0/2... )===
===(     295;0  0/2  1/3    0/120  0/2    0/111   1/12  1/2  0/2... )===

t/uri_saferedirect.t .............. ok

===(     296;0  0/2  1/3    0/120  0/2    0/111   1/12  0/2   0/... )===
===(     297;0  0/2  1/3    0/120  0/2    1/111   1/12  0/2   0/... )===

t/uri.t ........................... ok

===(     407;0  0/2  1/3    0/120  0/2   1/12  0/2   0/38    0/1... )===

t/dnsbl.t ......................... skipped: Net tests disabled

===(     407;0  0/2  1/3    0/120  0/2   1/12  0/2   0/38    0/1... )===

t/dnsbl_sc_meta.t ................. skipped: Net tests disabled

===(     407;0  0/2  1/3    0/120  0/2   1/12  0/2   0/38    0/1... )===
===(     408;0  0/2  1/3    0/120  0/2   1/12  0/2   0/38    1/1... )===
===(     460;0  0/2  1/3    0/120  1/2   1/12  0/2   0/38   52/1... )===

t/html_utf8.t ..................... ok

===(     461;0  0/2  1/3    0/120   1/12  0/2   0/38   52/104   ... )===
===(     462;0  0/2  1/3    0/120   1/12  0/2   0/38   52/104   ... )===

t/regexp_valid.t .................. ok

===(     500;0  0/2  1/3    0/120   1/12  0/2   0/38   52/104   ... )===

t/get_headers.t ................... ok

===(     552;0  0/2  1/3    0/120   1/12  0/2   0/38   0/26    0... )===

t/askdns.t ........................ skipped: Net tests disabled

===(     552;0  0/2  1/3    0/120   1/12  0/2   0/38   0/26    0... )===
===(     553;0  1/2  1/3    0/120   1/12  0/2   0/38   0/26    0... )===

t/dnsplatform.t ................... skipped: Net tests disabled

===(     553;0  1/2  1/3    0/120   1/12  0/2   0/38   0/26    0... )===
===(     554;0  1/2  1/3    0/120   1/12  1/2   0/38   0/26    0... )===
===(     555;0  1/2  1/3    0/120   1/12  1/2   1/38   0/26    0... )===

t/shortcircuit_before_dns.t ....... skipped: Net tests disabled

===(     563;0  1/2  1/3    0/120   1/12  1/2   9/38   0/26    0... )===
===(     564;1  1/2  2/3    0/120   1/12  1/2   9/38   0/26    0... )===

t/basic_lint_without_sandbox.t .... ok

===(     565;1  1/2    0/120   1/12  1/2   9/38   0/26    0/305 ... )===

t/dnsbl_subtests.t ................ skipped: Net tests disabled

===(     565;1  1/2    0/120   1/12  1/2   9/38   0/26    0/305 ... )===

t/rule_names.t .................... skipped: This test requires 'run_rule_name_tests' set to 'y'.

===(     565;1  1/2    0/120   1/12  1/2   9/38   0/26    0/305 ... )===
===(     566;1  1/2    0/120   1/12  1/2   9/38   1/26    0/305 ... )===
===(     582;1  1/2    0/120   1/12  1/2   9/38  16/26    0/305 ... )===

t/regexp_named_capture.t .......... ok

===(     595;1  1/2    0/120   1/12  1/2   9/38  16/26    0/305 ... )===
===(     596;1  1/2    1/120   1/12  1/2   9/38  16/26    0/305 ... )===
===(     622;1  1/2   24/120   3/12  1/2   9/38  16/26    0/305 ... )===

t/uridetail.t ..................... ok

===(     643;1  1/2   24/120   3/12   9/38  16/26    0/305  21/4... )===
===(     655;1  1/2   24/120   3/12  20/38  16/26    1/305  21/4... )===

t/get_all_headers.t ............... ok

===(     694;1  1/2   24/120   3/12  16/26   22/305  21/42  0/9 )=======

t/header.t ........................ ok

===(     704;1  1/2   24/120   3/12   22/305  21/42  0/9 )==============
===(     705;1  1/2   24/120   3/12   22/305  21/42  1/9 )==============

t/rule_types.t .................... ok

===(     713;1  1/2   24/120   3/12   22/305  21/42 )===================

t/basic_lint.t .................... ok

===(     714;1   24/120   3/12   22/305  21/42 )========================

t/rule_multiple.t ................. ok

===(     759;1   48/120   3/12   22/305 )===============================
===(     808;2   72/120   5/12   45/305 )===============================

t/basic_meta2.t ................... ok

===(     879;2   7/12   66/305 )========================================
===(     948;3  10/12  132/305 )========================================

t/uri_list.t ...................... ok
t/header_utf8.t ...................
t/header_utf8.t ................... 149/305
t/header_utf8.t ................... 172/305
t/header_utf8.t ................... 241/305
t/header_utf8.t ................... 298/305

t/header_utf8.t ................... ok

t/extracttext.t ................... 1/4
t/extracttext.t ................... 3/4
t/extracttext.t ................... 4/4

t/extracttext.t ................... ok

t/spamd_prefork_stress.t .......... skipped: Spamd prefork stress tests disabled

t/spamd_prefork_stress_2.t ........ skipped: Spamd prefork stress tests disabled

t/arc.t ........................... skipped: Net tests disabled

===(       0;8  0/?  0/?  0/?  0/?  0/?  0/?  0/?  0/?  0/?  0/?... )===

t/bayesbdb.t ...................... skipped: BerkeleyDB is unavailable

===(       0;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52  0/?  0/... )===
===(       1;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52   0/54  ... )===
===(      11;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52   0/54  ... )===

t/body_str.t ...................... ok

===(      22;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52   0/54  ... )===
===(      23;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52   0/54  ... )===

t/check_implemented.t ............. ok

===(      26;8   0/44  0/2  0/2  0/3  0/?   0/48   0/52   0/54  ... )===

t/cidrs.t ......................... ok

===(      90;8   0/44  0/2  0/2  0/3   0/54   0/48   0/52   0/54... )===
===(      91;9   0/44  0/2  0/2  0/3   0/54   0/48   0/52   0/54... )===

t/cpp_comments_in_spamc.t ......... ok

===(      91;9   0/44  0/2  0/2  0/3   0/54   0/48   0/52   0/54... )===# Note: This test when successful displays lockfile warning messages

===(      92;9   0/44  0/2  0/2  0/3   0/54   0/48   0/52   0/54... )===

t/config_errs.t ................... skipped: This script does not work yet. There are (a) lots of failures and (b) the 'plan' line means all tests are effectively ignored from 'make test'.

===(      92;9   0/44  0/2  0/2  0/3   0/54   0/48   0/52   0/54... )===
===(      93;9   0/44  0/2  0/2  0/3   0/54   1/48   0/52   0/54... )===
===(      94;9   0/44  0/2  0/2  0/3   0/54   1/48   0/52   1/54... )===
===(     104;9   0/44  0/2  0/2  0/3   0/54   6/48   1/52   5/54... )===
===(     149;9   0/44  0/2  0/2  0/3   0/54  21/48  17/52  18/54... )===

t/body_mod.t ...................... ok

===(     151;9   0/44  0/2  0/2  0/3   0/54  21/48  17/52  18/54... )===
===(     171;9   0/44  0/2  1/2  0/3   0/54  25/48  25/52  25/54... )===

t/autolearn_force.t ............... ok

===(     172;9   0/44  0/2  0/3   0/54  25/48  25/52  25/54   0/... )===
===(     179;9   0/44  0/2  0/3   1/54  28/48  25/52  28/54   0/... )===
===(     180;9   0/44  0/2  0/3   1/54  28/48  25/52  28/54   0/... )===
===(     186;9   0/44  0/2  0/3   1/54  29/48  28/52  29/54   1/... )===
===(     211;9   0/44  0/2  0/3  10/54  33/48  31/52  35/54   2/... )===
===(     219;9   0/44  0/2  0/3  10/54  33/48  35/52  35/54   2/... )===

t/date.t .......................... ok

===(     231;9   0/44  0/2  0/3  10/54  33/48  35/52  35/54   2/... )===

t/config_tree_recurse.t ........... ok

===(     233;9   0/44  0/2  0/3  11/54  33/48  35/52  35/54   2/... )===

t/blacklist_autolearn.t ........... ok

===(     237;9   0/44  0/2  0/3  12/54  33/48  35/52  35/54   4/... )===
===(     238;9   0/44  1/2  0/3  12/54  33/48  35/52  35/54   4/... )===
===(     240;9   0/44  1/2  0/3  12/54  33/48  35/52  35/54   5/... )===
===(     242;9   0/44  2/2  1/3  12/54  33/48  35/52  35/54   5/... )===

t/autolearn.t ..................... ok

===(     244;9   0/44  1/3  12/54  33/48  35/52  35/54   6/59  2... )===

t/blocklist_autolearn.t ........... ok

===(     248;9   0/44  2/3  13/54  33/48  35/52  35/54   7/59  0... )===

t/autolearn_force_fail.t .......... ok

===(     249;9   0/44  13/54  33/48  35/52  35/54   7/59  0/2  0... )===
===(     269;9   0/44  20/54  33/48  35/52  35/54  19/59  1/2  0... )===

t/config_text.t ................... ok

===(     270;9   0/44  20/54  33/48  35/52  35/54  19/59  0/6  1... )===

t/dcc.t ........................... skipped: Net tests disabled

===(     303;9   0/44  33/54  33/48  35/52  35/54  39/59  0/6  1... )===
===(     304;9   0/44  33/54  33/48  35/52  35/54  39/59  1/6  1... )===

t/cross_user_config_leak.t ........ ok

===(     309;9   0/44  33/54  33/48  35/52  35/54  39/59  1/4  0... )===

t/decodeshorturl.t ................ skipped: Net tests disabled

===(     309;9   0/44  33/54  33/48  35/52  35/54  39/59  1/4  0... )===
===(     310;9   0/44  33/54  33/48  35/52  35/54  39/59  1/4  1... )===# Jul 14 10:52:31.692 [3136] warn: auto-welcomelist: open of auto-welcomelist file failed: locker: safe_lock: cannot create tmp lockfile ./log/db_awl_path_welcome_block.UXpPDD/awl/this_lock_warning_is_ok.lock.localhost.3136 for ./log/db_awl_path_welcome_block.UXpPDD/awl/this_lock_warning_is_ok.lock: Not a directory

===(     312;10   1/44  33/54  33/48  35/52  35/54  39/59  1/4  ... )===
===(     313;10   1/44  33/54  33/48  35/52  35/54  39/59  1/4  ... )===

t/dmarc.t ......................... skipped: Net tests disabled

===(     315;10   1/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     316;10   1/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     317;10   1/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     318;10   1/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===

t/dkim.t .......................... skipped: Net tests disabled

===(     318;10   1/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     320;10   2/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===

t/db_awl_path_welcome_block.t ..... ok

===(     321;10   2/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===# Jul 14 10:52:31.780 [3134] warn: auto-welcomelist: open of auto-welcomelist file failed: locker: safe_lock: cannot create tmp lockfile ./log/db_awl_path.rCB4p4/awl/this_lock_warning_is_ok.lock.localhost.3134 for ./log/db_awl_path.rCB4p4/awl/this_lock_warning_is_ok.lock: Not a directory

===(     322;10   2/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     323;10   2/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     326;10   3/44  33/54  33/48  35/52  35/54  39/59  2/4  ... )===
===(     333;10   3/44  33/54  33/48  35/52  35/54  39/59  3/4  ... )===

t/db_awl_perms.t .................. ok

===(     336;10   3/44  33/54  33/48  35/52  35/54  39/59  3/4  ... )===

t/db_awl_perms_welcome_block.t .... ok

===(     338;10   4/44  33/54  33/48  35/52  35/54  39/59  4/4  ... )===

t/db_awl_path.t ................... ok

===(     338;10   4/44  33/54  33/48  35/52  35/54  39/59  1/8  ... )===

t/hashbl.t ........................ skipped: Net tests disabled

===(     349;10  11/44  33/54  33/48  37/52  35/54  39/59  2/8  ... )===

t/enable_compat.t ................. ok

===(     358;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===

t/desc_wrap.t ..................... ok

===(     367;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===
===(     375;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===
===(     376;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===
===(     379;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===

t/fromnamespoof.t ................. ok

===(     381;10  11/44  33/54  35/48  37/52  36/54  39/59  2/8  ... )===

t/authres.t ....................... ok

===(     415;10  34/54  35/48  37/52  36/54  39/59  2/8  3/8  2/... )===
===(     417;11  34/54  35/48  37/52  36/54  39/59  3/8  3/8  2/... )===

t/idn_dots.t ...................... ok

===(     422;11  34/54  35/48  37/52  36/54  39/59  3/8  3/8  2/... )===
===(     425;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===

t/if_can.t ........................ ok

===(     443;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===

t/lang_pl_tests.t ................. skipped: pl tests disabled

===(     443;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===
===(     445;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===

t/if_else.t ....................... ok

===(     465;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===
===(     466;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===

t/ip_addrs.t ...................... ok

===(     570;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===

t/gtube.t ......................... ok

===(     574;11  34/54  35/48  37/52  36/54  40/59  3/8  3/8  3/... )===
===(     583;11  34/54  35/48  37/52  36/54  40/59  3/8  4/8  3/... )===

t/ifversion.t ..................... ok

===(     586;11  34/54  35/48  37/52  36/54  40/59  3/8  4/8  3/... )===

t/memory_cycles.t ................. skipped: Devel::Cycle module required for this test

===(     587;11  34/54  35/48  37/52  36/54  40/59  4/8  4/8  3/... )===
===(     590;11  34/54  35/48  38/52  36/54  40/59  4/8  4/8  4/... )===
===(     598;11  34/54  35/48  38/52  38/54  40/59  4/8  4/8  4/... )===
===(     599;11  34/54  35/48  38/52  38/54  40/59  4/8  4/8  4/... )===
===(     607;11  34/54  35/48  38/52  38/54  40/59  4/8  4/8  4/... )===

t/local_tests_only.t .............. ok

===(     607;11  34/54  35/48  38/52  38/54  40/59  4/8  4/8  4/... )===
===(     610;11  34/54  35/48  38/52  38/54  40/59  4/8  4/8  4/... )===

t/missing_hb_separator.t .......... ok

===(     623;11  34/54  35/48  38/52  38/54  40/59  4/8  5/8  4/... )===
===(     624;11  34/54  35/48  38/52  38/54  40/59  4/8  5/8  4/... )===
===(     625;12  34/54  36/48  38/52  38/54  40/59  4/8  5/8  4/... )===
===(     626;12  34/54  36/48  38/52  38/54  40/59  4/8  5/8  4/... )===

t/metadata.t ...................... ok

===(     628;12  34/54  36/48  38/52  38/54  40/59  4/8  5/8  4/... )===

t/olevbmacro.t .................... skipped: Need IO::String for this test

===(     637;12  37/54  36/48  38/52  38/54  40/59  6/8  5/8  6/... )===
===(     654;12  37/54  36/48  38/52  38/54  40/59  6/8  5/8  6/... )===

t/lint_nocreate_prefs.t ........... ok

===(     660;12  37/54  36/48  38/52  38/54  40/59  6/8  5/8  6/... )===

t/freemail.t ...................... ok

===(     676;12  37/54  36/48  38/52  38/54  42/59  6/8  5/8  6/... )===

t/mkrules_else.t .................. ok

===(     683;12  37/54  36/48  38/52  38/54  42/59  6/8  5/8  6/... )===

t/db_based_welcomelist_ips.t ...... ok

===(     686;12  37/54  36/48  38/52  38/54  42/59  6/8  6/8  5/... )===
===(     695;12  37/54  36/48  38/52  38/54  42/59  6/8  6/8  5/... )===

t/nonspam.t ....................... ok

===(     695;12  37/54  36/48  38/52  38/54  42/59  6/8  6/8  5/... )===

t/perlcritic.t .................... skipped: This test requires Test::Perl::Critic

===(     695;12  37/54  36/48  38/52  38/54  42/59  6/8  6/8  5/... )===

t/db_based_whitelist.t ............ ok

===(     697;12  37/54  36/48  38/52  38/54  42/59  6/8  5/8  0/... )===
===(     698;12  37/54  36/48  38/52  38/54  42/59  6/8  5/8  0/... )===

t/db_based_welcomelist.t .......... ok

===(     701;12  37/54  36/48  38/52  38/54  42/59  5/8  0/3  17... )===

t/podchecker.t .................... skipped: This test requires Test::Pod

===(     705;12  37/54  36/48  38/52  38/54  42/59  5/8  0/3  17... )===
===(     706;12  37/54  36/48  38/52  38/54  42/59  5/8  0/3  17... )===

t/pdfinfo.t ....................... ok

===(     722;12  37/54  36/48  38/52  38/54  42/59  5/8  0/3  17... )===

t/db_based_whitelist_ips.t ........ ok

===(     726;12  37/54  36/48  38/52  38/54  42/59  0/3  17/23  ... )===
===(     727;13  37/54  36/48  38/52  38/54  42/59  0/3  18/23  ... )===

t/freemail_welcome_block.t ........ ok

===(     732;13  37/54  36/48  38/52  38/54  42/59  0/3  1/8   9... )===

t/pyzor.t ......................... skipped: Net tests disabled

===(     734;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===
===(     743;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===

t/razor2.t ........................ skipped: Net tests disabled

===(     743;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===
===(     744;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===

t/plugin.t ........................ ok

===(     749;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===
===(     750;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===

t/plugin_file.t ................... ok

===(     758;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===
===(     759;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===

t/plugin_priorities.t ............. ok

===(     760;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8   9... )===
===(     765;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===

t/priorities.t .................... ok

===(     776;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===
===(     785;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===
===(     786;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===
===(     788;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===
===(     789;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===

t/priorities_welcome_block.t ...... ok

===(     797;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===

t/prefs_include.t ................. ok

===(     799;13  37/54  36/48  40/52  38/54  42/59  0/3  1/8  13... )===

t/phishing.t ...................... ok

===(     806;13  37/54  39/48  40/52  40/54  42/59  0/3  2/8  13... )===
===(     807;13  37/54  39/48  40/52  40/54  42/59  0/3  2/8  13... )===

t/bayessdbm.t ..................... ok

===(     866;13  37/54  39/48  40/54  42/59  0/3  2/8  13/26  56... )===

t/rcvd_parser.t ................... ok

===(     998;13  37/54  39/48  40/54  42/59  0/3  2/8  13/26  56... )===
===(    1013;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  56... )===
===(    1027;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/relative_scores.t ............... ok

===(    1060;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===
===(    1063;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/recreate.t ...................... ok

===(    1065;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/originating_ip_hdr.t ............ ok

===(    1070;13  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/reuse.t ......................... skipped: no mass check

===(    1086;14  38/54  39/48  40/54  42/59  0/3  2/8  18/26  66... )===
===(    1103;14  38/54  42/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/reportheader.t .................. ok

===(    1113;14  38/54  42/48  40/54  42/59  0/3  2/8  18/26  66... )===
===(    1118;14  38/54  43/48  40/54  42/59  0/3  2/8  18/26  66... )===

t/bayesdbm_flock.t ................ ok

===(    1130;14  38/54  44/54  42/59  0/3  2/8  18/26  66/97   8... )===
===(    1131;14  38/54  44/54  42/59  0/3  2/8  18/26  66/97   8... )===

t/root_spamd.t .................... skipped: root tests disabled

===(    1136;14  38/54  47/54  42/59  0/3  2/8  18/26  67/97   8... )===

t/bayessdbm_seen_delete.t ......... ok

===(    1149;14  38/54  42/59  0/3  2/8  18/26  67/97   92/128  ... )===
===(    1157;14  38/54  42/59  0/3  2/8  18/26  67/97   99/128  ... )===

t/reportheader_8bit.t ............. ok

===(    1159;14  38/54  42/59  0/3  2/8  18/26  67/97   99/128  ... )===

t/line_endings.t .................. ok

===(    1168;14  38/54  42/59  0/3  2/8  67/97   99/128  2/6   2... )===

t/root_spamd_tell.t ............... skipped: root tests disabled

===(    1168;14  38/54  42/59  0/3  2/8  67/97   99/128  2/6   2... )===

t/root_spamd_tell_paranoid.t ...... skipped: root tests disabled

===(    1170;14  38/54  42/59  0/3  4/8  67/97   99/128  2/6   2... )===

t/root_spamd_tell_x.t ............. skipped: root tests disabled

===(    1183;14  38/54  42/59  0/3  4/8  67/97  112/128  2/6   2... )===

t/root_spamd_tell_x_paranoid.t .... skipped: root tests disabled

===(    1185;14  40/54  42/59  0/3  4/8  67/97  112/128  2/6   2... )===# skipping IP::Country::DB_File tests (not installed or DB_File bdb version too old)

t/root_spamd_u_dcc.t .............. skipped: root tests disabled

===(    1201;14  40/54  42/59  0/3  4/8  77/97  112/128  4/6   2... )===

t/root_spamd_x_u.t ................ skipped: root tests disabled

===(    1201;14  40/54  42/59  0/3  4/8  77/97  112/128  4/6   2... )===

t/root_spamd_x_paranoid.t ......... skipped: root tests disabled

===(    1202;14  40/54  42/59  0/3  4/8  78/97  112/128  4/6   2... )===

t/root_spamd_u.t .................. skipped: root tests disabled

===(    1202;14  40/54  42/59  0/3  4/8  78/97  112/128  4/6   2... )===

t/root_spamd_virtual.t ............ skipped: root tests disabled

===(    1203;14  40/54  42/59  0/3  4/8  79/97  112/128  4/6   2... )===

t/root_spamd_x.t .................. skipped: root tests disabled

===(    1203;14  40/54  42/59  0/3  4/8  79/97  112/128  4/6   2... )===

t/relaycountry.t .................. ok

===(    1209;14  40/54  43/59  0/3  4/8  80/97  115/128  4/6   2... )===

t/re_base_extraction.t ............ ok

===(    1227;14  40/54  44/59  0/3  4/8  84/97  4/6   2/10  4/8 ... )===

t/mkrules.t ....................... ok

===(    1240;14  40/54  44/59  0/3  4/8  4/6   2/10  4/8  0/1  0... )===

t/sa_txrep_sql.t .................. skipped: Net tests disabled

===(    1245;15  40/54  44/59  0/3  4/8  4/6   7/10  4/8  0/1  0... )===

t/sa_txrep_welcomelist_out.t ...... skipped: Net tests disabled

===(    1245;15  40/54  44/59  0/3  4/8  4/6   7/10  4/8  0/1  0... )===

t/recips.t ........................ ok

===(    1253;15  43/54  47/59  0/3  4/8   7/10  4/8  0/1  0/1  0... )===
===(    1254;15  43/54  47/59  0/3  4/8   7/10  4/8  0/1  0/1  0... )===

t/sha1.t .......................... ok

===(    1268;15  43/54  47/59  0/3  4/8   7/10  4/8  0/1  0/1  0... )===

t/report_safe.t ................... ok

===(    1272;15  43/54  47/59  0/3  4/8   7/10  0/1  0/1  0/7  0... )===
===(    1273;15  43/54  47/59  0/3  4/8   7/10  0/1  0/1  0/7  0... )===
===(    1274;15  43/54  47/59  0/3  4/8   7/10  1/1  0/1  0/7  0... )===

t/sa_awl.t ........................ ok

===(    1274;15  43/54  47/59  0/3  4/8   7/10  0/1  0/7  0/?  1... )===
===(    1275;15  43/54  47/59  0/3  4/8   7/10  0/1  0/7  0/?  1... )===

t/spam.t .......................... ok

===(    1281;15  43/54  47/59  0/3  4/8   7/10  0/1  0/7  0/?  1... )===

t/recursion.t ..................... ok

===(    1284;15  43/54  47/59  0/3  4/8  0/1  0/7  0/?  1/8   0/... )===
===(    1285;15  43/54  47/59  0/3  4/8  1/1  0/7  0/?  1/8   0/... )===

t/sa_awl_welcome_block.t .......... ok

===(    1285;15  43/54  47/59  0/3  4/8  0/7  0/?  1/8   0/21  0... )===
===(    1286;15  43/54  47/59  0/3  4/8  0/7  0/?  1/8   1/21  0... )===

t/spamc_H.t ....................... skipped: Net tests disabled

===(    1293;15  43/54  49/59  0/3  4/8  0/7   0/24  1/8   6/21 ... )===
===(    1298;16  46/54  49/59  0/3  6/8  0/7   0/24  1/8   6/21 ... )===

t/bayesdbm.t ...................... ok

===(    1306;16  49/59  0/3  6/8  0/7   0/24  1/8   6/21  0/2  0... )===

t/bayessql.t ...................... ok

===(    1330;16  0/3  7/8  0/7   0/24  2/8  18/21  0/2  0/9  0/2... )===

t/shortcircuit.t .................. ok

===(    1333;16  0/3  7/8  0/7   0/24  2/8  0/2  0/9  0/2  0/2  ... )===
===(    1334;17  0/3  8/8  0/7   0/24  2/8  0/2  0/9  0/2  0/2  ... )===

t/lang_lint.t ..................... ok

===(    1334;17  0/3  0/7   0/24  2/8  0/2  0/9  0/2  0/2  0/2  ... )===
===(    1336;17  0/3  0/7   0/24  3/8  1/2  0/9  0/2  0/2  0/2  ... )===

t/spamc.t ......................... ok

===(    1337;17  0/3  0/7   0/24  3/8  0/9  0/2  0/2  0/2  0/4  ... )===
===(    1338;17  0/3  0/7   0/24  3/8  0/9  1/2  0/2  0/2  0/4  ... )===

t/spamc_bug6176.t ................. ok

===(    1339;17  0/3  0/7   0/24  3/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1341;17  0/3  0/7   0/24  4/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1343;18  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===

t/spamc_l.t ....................... ok

===(    1346;18  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1347;18  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===

t/spamc_y.t ....................... ok

===(    1348;18  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1349;19  0/3  0/7   0/24  6/8  0/9  0/2  0/2  0/4  0/2  ... )===

t/sa_txrep.t ...................... ok

===(    1351;19  0/3  0/7   0/24  0/9  0/2  0/2  0/4  0/2  0/5  ... )===
===(    1352;21  0/3  1/7   0/24  0/9  0/2  0/2  0/4  0/2  0/5  ... )===
===(    1357;22  0/3  5/7   0/24  1/9  0/2  0/2  0/4  0/2  0/5  ... )===
===(    1359;22  0/3  5/7   0/24  2/9  0/2  0/2  1/4  0/2  0/5  ... )===
===(    1363;22  0/3  5/7   0/24  2/9  0/2  0/2  4/4  1/2  0/5  ... )===
===(    1365;22  0/3  6/7   0/24  2/9  0/2  0/2  4/4  1/2  0/5  ... )===
===(    1366;22  0/3  6/7   0/24  2/9  0/2  0/2  4/4  1/2  1/5  ... )===Failed to create connection to spamd daemon: Connection refused

===(    1372;23  0/3  7/7   0/24  2/9  0/2  0/2  4/4  1/2  2/5  ... )===

t/sa_check_spamd.t ................ ok

===(    1372;23  0/3   0/24  2/9  0/2  0/2  4/4  1/2  2/5  5/9  ... )===
===(    1375;23  0/3   0/24  2/9  0/2  0/2  4/4  1/2  2/5  7/9  ... )===
===(    1376;23  0/3   0/24  2/9  0/2  0/2  4/4  1/2  2/5  7/9  ... )===

t/spamd_ldap.t .................... skipped: LDAP tests disabled

===(    1382;23  0/3   0/24  2/9  0/2  0/2  4/4  1/2  2/5  7/9  ... )===

t/spamc_B.t ....................... ok

===(    1389;23  0/3   0/24  0/2  0/2  4/4  1/2  2/5  7/9   4/18... )===

t/spamc_cf.t ...................... ok

===(    1391;23  0/3   0/24  0/2  0/2  1/2  2/5  7/9   6/18  4/7... )===
===(    1392;23  0/3   0/24  0/2  1/2  1/2  2/5  7/9   6/18  4/7... )===
===(    1393;23  0/3   1/24  0/2  1/2  1/2  2/5  7/9   6/18  4/7... )===
===(    1394;23  0/3   1/24  1/2  1/2  1/2  2/5  7/9   6/18  4/7... )===
===(    1395;23  0/3   1/24  1/2  1/2  1/2  2/5  7/9   6/18  4/7... )===

t/spamc_E.t ....................... ok

===(    1404;23  0/3   1/24  1/2  1/2  2/5  7/9   6/18  4/7   9/... )===# NOTE: A rare single failure in this test may be a race condition in the test that can be ignored

t/spamc_headers.t ................. ok

===(    1421;23  0/3   7/24  1/2  1/2  7/9  14/18  4/7   9/49  0... )===
===(    1422;24  0/3   7/24  1/2  1/2  8/9  14/18  4/7   9/49  0... )===

t/spamc_optC.t .................... ok

===(    1423;24  0/3   7/24  1/2  1/2  14/18  4/7   9/49  0/9   ... )===

t/spamd_prefork_stress_3.t ........ skipped: Spamd prefork stress tests disabled

===(    1429;24  0/3  10/24  1/2  1/2  17/18  4/7   9/49  0/9   ... )===
===(    1430;24  0/3  10/24  1/2  1/2  17/18  4/7   9/49  0/9   ... )===

t/spamd_prefork_stress_4.t ........ skipped: Spamd prefork stress tests disabled

===(    1440;24  0/3  10/24  1/2  1/2  17/18  4/7   9/49  0/9  1... )===
===(    1441;24  0/3  10/24  1/2  1/2  17/18  4/7   9/49  0/9  1... )===
===(    1456;25  0/3  10/24  1/2  1/2  18/18  4/7   9/49  0/9  1... )===

t/spamc_optL.t .................... ok

===(    1456;25  0/3  10/24  1/2  1/2  4/7   9/49  0/9  11/14  2... )===
===(    1459;25  0/3  12/24  1/2  1/2  4/7   9/49  1/9  11/14  2... )===

t/spamc_z.t ....................... ok

===(    1467;25  0/3  12/24  1/2  1/2  4/7   9/49  11/14  2/5  1... )===

t/spamd.t ......................... ok

===(    1470;25  0/3  12/24  1/2  1/2  4/7   9/49  2/5  14/52   ... )===

t/spamc_c.t ....................... ok

===(    1474;25  0/3  15/24  1/2  4/7   9/49  2/5  14/52    0/11... )===

t/spamc_c_stdout_closed.t ......... ok

===(    1475;25  0/3  15/24  4/7   9/49  2/5  14/52    0/110   0... )===
===(    1476;25  0/3  15/24  4/7   9/49  2/5  14/52    0/110   0... )===

t/spamd_allow_user_rules.t ........ ok

===(    1485;25  0/3  15/24  4/7   9/49  14/52    0/110   0/93  ... )===
===(    1496;26  0/3  22/24  4/7   9/49  18/52    0/110   0/93  ... )===

t/sa_compile.t .................... ok

===(    1498;26  0/3  4/7   9/49  18/52    0/110   0/93   0/93  ... )===

t/spamc_x_e.t ..................... ok

===(    1501;26  0/3   9/49  18/52    0/110   0/93   0/93   0/22... )===
===(    1502;26  0/3   9/49  18/52    1/110   0/93   0/93   0/22... )===
===(    1506;27  0/3   9/49  18/52    4/110   1/93   0/93   0/22... )===
===(    1508;28  0/3   9/49  18/52    4/110   2/93   1/93   0/22... )===
===(    1516;29  0/3   9/49  18/52    7/110   5/93   3/93   0/22... )===
===(    1519;30  0/3   9/49  18/52    8/110   5/93   5/93   0/22... )===
===(    1526;30  0/3   9/49  18/52   14/110   5/93   5/93   1/22... )===
===(    1542;30  0/3   9/49  18/52   14/110   5/93   5/93  16/22... )===
===(    1557;30  0/3   9/49  18/52   14/110   5/93   5/93  16/22... )===
===(    1558;31  0/3   9/49  18/52   14/110   5/93   5/93  16/22... )===
===(    1564;31  0/3   9/49  18/52   15/110   5/93   5/93  16/22... )===

t/spamd_maxsize.t ................. ok

===(    1565;31  0/3  10/49  18/52   15/110   5/93   5/93  16/22... )===

t/spamd_maxchildren.t ............. ok

===(    1572;31  0/3  11/49  18/52   15/110   5/93   5/93  15/20... )===
===(    1573;31  0/3  11/49  18/52   15/110   5/93   5/93  15/20... )===

t/spamd_parallel.t ................ ok

===(    1587;31  0/3  11/49  18/52   15/110   5/93   5/93  6/6  ... )===

t/spamd_plugin.t .................. ok

===(    1587;32  0/3  11/49  18/52   15/110   5/93   5/93  0/4  ... )===
===(    1588;32  0/3  11/49  18/52   15/110   5/93   5/93  1/4  ... )===

t/spamd_port.t .................... ok

===(    1591;32  0/3  11/49  18/52   15/110   5/93   5/93  10/10... )===perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_CTYPE = (unset),
	LC_NUMERIC = (unset),
	LC_COLLATE = (unset),
	LC_TIME = (unset),
	LC_MESSAGES = (unset),
	LC_MONETARY = (unset),
	LC_ADDRESS = (unset),
	LC_IDENTIFICATION = (unset),
	LC_MEASUREMENT = (unset),
	LC_PAPER = (unset),
	LC_TELEPHONE = (unset),
	LC_NAME = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").

===(    1592;39  0/3  11/49  18/52   16/110   5/93   5/93  10/10... )===
===(    1594;39  0/3  11/49  18/52   16/110   5/93   5/93  10/10... )===

t/spamd_protocol_10.t ............. ok

===(    1594;39  0/3  11/49  18/52   16/110   5/93   5/93  1/6  ... )===
===(    1595;39  0/3  11/49  18/52   16/110   5/93   5/93  1/6  ... )===
===(    1596;39  0/3  11/49  18/52   16/110   5/93   5/93  1/6  ... )===
===(    1599;39  0/3  11/49  18/52   16/110   5/93   5/93  2/6  ... )===
===(    1601;39  0/3  11/49  18/52   16/110   5/93   5/93  2/6  ... )===
===(    1602;39  0/3  11/49  18/52   16/110   5/93   5/93  2/6  ... )===
===(    1603;39  0/3  11/49  18/52   16/110   5/93   5/93  2/6  ... )===

t/spamd_stop.t .................... ok

===(    1616;39  0/3  11/49  18/52   16/110   5/93   5/93  4/6  ... )===

t/spamd_symbols.t ................. ok

===(    1620;39  0/3  11/49  18/52   16/110   5/93   5/93  5/6  ... )===

t/spamd_report.t .................. ok

===(    1631;39  0/3  11/49  18/52   16/110   5/93   5/93   6/10... )===

t/spamd_syslog.t .................. ok

===(    1644;39  0/3  11/49  18/52   16/110   5/93   5/93   9/10... )===

t/spamd_ssl_z.t ................... ok

===(    1647;39  0/3  11/49  18/52   16/110   5/93   5/93   9/10... )===	Not found: firstline =  Return-Path: sb55sb55@yahoo.com at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: endsinnums =  TEST_ENDSNUMS at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: noreal =  TEST_NOREALNAME at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: flag =  X-Spam-Flag: YES at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: stars =  X-Spam-Level: ********** at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: status =  X-Spam-Status: Yes, score= at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
Output can be examined in: log/spamd_ssl.p2eaB7/d.spamd_ssl/out.0
# Looks like you failed 6 tests of 9.

t/spamd_ssl.t ..................... Dubious, test returned 6 (wstat 1536, 0x600)
Failed 6/9 subtests

===(    1647;39  0/3  11/49  18/52   16/110   5/93   5/93   9/10... )===

t/spamd_report_ifspam.t ........... ok

===(    1649;39  0/3  11/49  18/52   16/110   5/93   5/93  18/32... )===

t/spamd_sql_prefs.t ............... ok

===(    1663;39  0/3  11/49  18/52   16/110   5/93   5/93  0/4  ... )===

t/spf.t ........................... skipped: Net tests disabled

===(    1684;39  0/3  11/49  18/52   37/110   5/93   5/93  0/4  ... )===

t/spf_welcome_block.t ............. skipped: Net tests disabled

===(    1684;39  0/3  11/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1685;39  0/3  11/49  18/52   37/110   5/93   5/93  0/4  ... )===

t/stop_always_matching_regexps.t .. ok

===(    1696;39  0/3  11/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1697;39  0/3  11/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1706;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1707;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1708;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1710;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1711;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===

t/stripmarkup.t ................... ok

===(    1714;39  0/3  13/49  18/52   37/110   5/93   5/93  0/4  ... )===
===(    1715;39  0/3  13/49  18/52   37/110   5/93   5/93  1/4  ... )===

t/spamd_unix.t .................... ok

===(    1718;39  0/3  13/49  18/52   37/110   5/93   5/93   0/10... )===
===(    1719;39  0/3  13/49  18/52   37/110   5/93   5/93   0/10... )===

t/tainted_msg.t ................... ok

===(    1727;39  0/3  13/49  18/52   37/110   5/93   5/93   0/10... )===
===(    1728;40  0/3  13/49  18/52   37/110   5/93   5/93   1/10... )===

t/spamd_unix_and_tcp.t ............ ok

===(    1737;40  0/3  13/49  18/52   37/110   5/93   5/93   0/20... )===
===(    1738;40  0/3  13/49  18/52   37/110   5/93   5/93   0/20... )===

t/util_wrap.t ..................... ok

===(    1742;40  0/3  13/49  18/52   37/110   5/93   5/93   0/20... )===
===(    1746;40  0/3  13/49  18/52   37/110   5/93   5/93   0/20... )===
===(    1753;40  0/3  13/49  18/52   37/110   5/93   5/93   0/20... )===
===(    1754;40  0/3  13/49  18/52   37/110   5/93   5/93   1/20... )===

t/spamd_user_rules_leak.t ......... ok

===(    1773;40  0/3  13/49  18/52   37/110   5/93   5/93  0/3  ... )===

t/text_bad_ctype.t ................ ok

===(    1774;40  0/3  13/49  18/52   37/110   5/93   5/93  0/3  ... )===
===(    1775;40  0/3  13/49  18/52   37/110   5/93   5/93  1/3  ... )===

t/spamd_utf8.t .................... ok

===(    1777;40  0/3  13/49  18/52   37/110   5/93   5/93  7/8  ... )===
===(    1781;40  0/3  13/49  18/52   40/110   5/93   5/93  7/8  ... )===
===(    1800;40  0/3  13/49  18/52   40/110   5/93   5/93  7/8  ... )===
===(    1807;40  0/3  13/49  18/52   40/110   5/93   5/93  7/8  ... )===
===(    1814;40  0/3  13/49  18/52   40/110   5/93   5/93  8/8  ... )===

t/spamd_welcomelist_leak.t ........ ok

===(    1815;40  0/3  13/49  18/52   40/110   5/93   5/93  0/8  ... )===
===(    1834;40  0/3  13/49  31/52   40/110   5/93   5/93  0/8  ... )===

t/spamc_x_E_R.t ................... ok

===(    1880;40  0/3  35/52   40/110   5/93   5/93  0/8   7/23  ... )===
===(    1885;40  0/3  36/52   40/110   5/93   5/93  0/8   7/23  ... )===

t/welcomelist_to.t ................ ok

===(    1885;40  0/3  36/52   40/110   5/93   5/93  0/8   7/23  ... )===
===(    1887;40  0/3  36/52   40/110   5/93   5/93  0/8   7/23  ... )===
===(    1917;41  0/3  36/52   40/110   5/93   5/93  0/8  10/23  ... )===

t/welcomelist_subject.t ........... ok

===(    1926;41  0/3  36/52   40/110   5/93   5/93  0/8  10/23  ... )===
===(    1966;41  0/3  39/52   40/110   5/93   5/93  0/8  13/23  ... )===
===(    1981;41  0/3  39/52   40/110   5/93   5/93  0/8  13/23  ... )===
===(    1996;41  0/3  39/52   40/110   5/93   5/93  0/8  13/23  ... )===
===(    2000;41  0/3  39/52   40/110   5/93   5/93  0/8  13/23  ... )===

t/whitelist_to.t .................. ok

===(    2000;41  0/3  39/52   40/110   5/93   5/93  0/8  13/23  ... )===

t/trust_path.t .................... ok

===(    2020;41  0/3  39/52   40/110   5/93   5/93  0/8  16/23  ... )===

t/whitelist_subject.t ............. ok

===(    2043;41  0/3  45/52   40/110   5/93   5/93  0/8  16/23  ... )===

t/utf8.t .......................... ok

===(    2050;41  0/3  45/52   40/110   5/93   5/93  0/8  16/23  ... )===
===(    2054;42  0/3  45/52   40/110   5/93   5/93  0/8  19/23  ... )===

t/wlbl_uri.t ...................... ok

===(    2077;42  0/3  48/52   40/110   5/93   5/93  0/8  19/23  ... )===

t/strip_no_subject.t .............. ok

===(    2105;42  0/3  49/52   46/110   5/93   5/93  0/8  22/23  ... )===

t/sql_based_welcomelist.t ......... ok

===(    2108;42  0/3  49/52   46/110   5/93   5/93  0/8  22/23  ... )===

t/sql_based_whitelist.t ........... ok

===(    2115;42  0/3  49/52   46/110   5/93   5/93  0/8  22/98  ... )===
===(    2122;43  0/3  49/52   46/110   5/93   5/93  0/8  22/98  ... )===

t/welcomelist_from.t .............. ok

===(    2129;43  0/3  49/52   46/110   5/93   5/93  0/8  25/98  ... )===

t/spamd_client.t .................. ok

===(    2142;43  0/3   48/110   5/93   5/93  0/8  27/98   4/33  ... )===

t/whitelist_from.t ................ ok

===(    2159;43  0/3   48/110   5/93   5/93  0/8  30/98   5/33  ... )===
===(    2162;44  0/3   48/110   5/93   5/93  0/8  31/98   5/33  ... )===
===(    2198;45  0/3   51/110  14/93   5/93  0/8  37/98   5/33  ... )===
===(    2240;46  0/3   51/110  20/93  14/93  0/8  46/98   6/33  ... )===

t/welcomelist_addrs.t ............. ok

===(    2256;46  0/3   51/110  23/93  22/93  0/8  47/98   6/33  ... )===

t/whitelist_addrs.t ............... ok

===(    2265;46  0/3   56/110  23/93  22/93  0/8  50/98   6/33 )========
===(    2266;46  0/3   56/110  23/93  22/93  1/8  50/98   6/33 )========
===(    2280;47  0/3   56/110  23/93  23/93  7/8  55/98   8/33 )========

t/spamd_whitelist_leak.t .......... ok

===(    2289;47  0/3   59/110  23/93  23/93  60/98   8/33 )=============
===(    2292;48  0/3   59/110  23/93  23/93  63/98   8/33 )=============
===(    2305;49  0/3   62/110  23/93  23/93  71/98  10/33 )=============
===(    2313;50  0/3   62/110  23/93  23/93  78/98  11/33 )=============
===(    2328;51  0/3   69/110  23/93  23/93  86/98  11/33 )=============
===(    2337;52  0/3   70/110  23/93  23/93  93/98  12/33 )=============

t/strip2.t ........................ ok

===(    2342;52  0/3   70/110  23/93  23/93  12/33 )====================
===(    2347;54  0/3   73/110  24/93  23/93  13/33 )====================
===(    2358;55  0/3   75/110  31/93  24/93  14/33 )====================
===(    2370;56  0/3   81/110  32/93  28/93  15/33 )====================
===(    2378;58  0/3   85/110  32/93  32/93  15/33 )====================
===(    2384;59  0/3   90/110  32/93  32/93  16/33 )====================
===(    2387;60  0/3   93/110  32/93  32/93  16/33 )====================
===(    2392;62  0/3   97/110  32/93  32/93  17/33 )====================
===(    2393;63  0/3   97/110  33/93  32/93  17/33 )====================
===(    2407;64  0/3  103/110  40/93  33/93  17/33 )====================
===(    2417;65  0/3  106/110  41/93  38/93  18/33 )====================
===(    2423;66  0/3  107/110  41/93  41/93  20/33 )====================

t/spamd_hup.t ..................... ok

===(    2428;67  0/3  41/93  41/93  22/33 )=============================
===(    2429;68  0/3  41/93  41/93  23/33 )=============================
===(    2432;71  0/3  41/93  41/93  26/33 )=============================
===(    2435;72  0/3  42/93  41/93  28/33 )=============================
===(    2443;73  0/3  49/93  42/93  28/33 )=============================

t/timeout.t ....................... ok

===(    2452;73  0/3  50/93  45/93 )====================================
===(    2453;74  0/3  50/93  46/93 )====================================
===(    2458;81  0/3  51/93  50/93 )====================================
===(    2466;82  0/3  58/93  51/93 )====================================
===(    2474;83  0/3  59/93  58/93 )====================================
===(    2476;90  0/3  60/93  59/93 )====================================
===(    2481;91  0/3  64/93  60/93 )====================================
===(    2488;92  0/3  68/93  63/93 )====================================
===(    2494;99  0/3  69/93  68/93 )====================================
===(    2502;100  0/3  76/93  69/93 )===================================
===(    2507;101  0/3  77/93  73/93 )===================================
===(    2512;108  0/3  78/93  77/93 )===================================
===(    2515;109  0/3  80/93  78/93 )===================================
===(    2528;110  0/3  86/93  85/93 )===================================
===(    2530;117  0/3  87/93  86/93 )===================================
===(    2533;118  0/3  89/93  87/93 )===================================
===(    2536;119  0/3  90/93  89/93 )===================================
===(    2540;120  0/3  93/93  90/93 )===================================

t/spamd_kill_restart.t ............ ok

===(    2541;120  0/3  91/93 )==========================================
===(    2542;121  0/3  92/93 )==========================================

t/spamd_kill_restart_rr.t ......... ok
t/debug.t .........................
t/debug.t ......................... 1/3

t/debug.t ......................... ok

Test Summary Report
-------------------
t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
Files=216, Tests=3673, 311 wallclock secs ( 1.45 usr  0.33 sys + 179.19 cusr 65.59 csys = 246.56 CPU)
Result: FAIL
Failed 1/216 test programs. 6/3673 subtests failed.
make: *** [Makefile:1518: test_dynamic] Error 255
`</pre>
