From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 11:29:03 +0000
Message-ID: <401737.c3069133592@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069133592
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's also the relevant spamd log in `spamd.out.0`:

<pre>`
Jul 14 10:52:47.890 [5520] dbg: logger: adding facilities: all
Jul 14 10:52:47.890 [5520] dbg: logger: logging level is DBG
Jul 14 10:52:47.891 [5520] dbg: logger: successfully opened file log/spamd_ssl.p2eaB7/d.spamd_ssl/spamd.err.0.timestamped
Jul 14 10:52:47.891 [5520] dbg: logger: successfully added file method
Jul 14 10:52:47.891 [5520] dbg: spamd: will perform setuids? 0
Jul 14 10:52:47.891 [5520] dbg: spamd: socket module of choice: IO::Socket::IP 0.42, Socket 2.038, have PF_INET, have PF_INET6, using Socket::getaddrinfo, AI_ADDRCONFIG is supported
Jul 14 10:52:47.891 [5520] dbg: spamd: ssl socket specification: "127.0.0.1", IP address: 127.0.0.1, port: 40980
Jul 14 10:52:47.891 [5520] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 40980
Jul 14 10:52:47.910 [5520] dbg: spamd: creating IO::Socket::SSL socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 40980, Proto: tcp, ReuseAddr: 1, SSL_cert_file: data/etc/testhost.cert, SSL_key_file: data/etc/testhost.key, SSL_server: 1, SSL_verify_mode: 2, Type: 1, V6Only: 1
Jul 14 10:52:47.921 [5520] dbg: spamd: created IO::Socket::SSL socket on [127.0.0.1]:40980
Jul 14 10:52:47.921 [5520] dbg: spamd: server listen sockets fd bit field: 00000100
Jul 14 10:52:47.921 [5520] dbg: logger: adding facilities: all
Jul 14 10:52:47.921 [5520] dbg: logger: logging level is DBG
Jul 14 10:52:47.921 [5520] dbg: generic: SpamAssassin version 4.0.1
Jul 14 10:52:47.921 [5520] dbg: generic: Perl 5.040000, PREFIX=@@PREFIX@@, DEF_RULES_DIR=@@DEF_RULES_DIR@@, LOCAL_RULES_DIR=@@LOCAL_RULES_DIR@@, LOCAL_STATE_DIR=@@LOCAL_STATE_DIR@@
Jul 14 10:52:47.921 [5520] dbg: config: timing enabled
Jul 14 10:52:47.921 [5520] dbg: config: score set 0 chosen.
Jul 14 10:52:47.923 [5520] dbg: spamd: Preloading modules with HOME=/build/.spamassassin5520KgMLurtmp
Jul 14 10:52:47.923 [5520] dbg: config: using "/build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules" for site rules pre files
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/init.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v310.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v312.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v320.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v330.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v340.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v341.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v342.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v343.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v400.pre
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v401.pre
Jul 14 10:52:47.923 [5520] dbg: config: using "/build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules" for sys rules pre files
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/01_test_rules.pre
Jul 14 10:52:47.923 [5520] dbg: config: using "/build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules" for default rules dir
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/01_test_rules.cf
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/20_aux_tlds.cf
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/72_active.cf
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/99_test_default.cf
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/local.cf
Jul 14 10:52:47.923 [5520] dbg: config: read file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/regression_tests.cf
Jul 14 10:52:47.923 [5520] dbg: config: using "/build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules" for site rules dir
Jul 14 10:52:47.924 [5520] dbg: config: parsing file (pre_config_text)
Jul 14 10:52:47.924 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/init.pre
Jul 14 10:52:47.924 [5520] dbg: config: enabling compatibility flag welcomelist_blocklist
Jul 14 10:52:47.924 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::URIDNSBL from @INC
Jul 14 10:52:47.926 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::SPF from @INC
Jul 14 10:52:47.928 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v310.pre
Jul 14 10:52:47.928 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Pyzor from @INC
Jul 14 10:52:47.930 [5520] dbg: pyzor: local tests only, disabling Pyzor
Jul 14 10:52:47.930 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Razor2 from @INC
Jul 14 10:52:47.931 [5520] dbg: razor2: local tests only, skipping Razor
Jul 14 10:52:47.931 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::SpamCop from @INC
Jul 14 10:52:47.936 [5520] dbg: reporter: local tests only, disabling SpamCop
Jul 14 10:52:47.936 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::AutoLearnThreshold from @INC
Jul 14 10:52:47.937 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::WelcomeListSubject from @INC
Jul 14 10:52:47.938 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::MIMEHeader from @INC
Jul 14 10:52:47.939 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::ReplaceTags from @INC
Jul 14 10:52:47.940 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v312.pre
Jul 14 10:52:47.940 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::DKIM from @INC
Jul 14 10:52:47.944 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v320.pre
Jul 14 10:52:47.944 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Check from @INC
Jul 14 10:52:47.948 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::HTTPSMismatch from @INC
Jul 14 10:52:47.949 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::URIDetail from @INC
Jul 14 10:52:47.949 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Bayes from @INC
Jul 14 10:52:47.953 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::BodyEval from @INC
Jul 14 10:52:47.954 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::DNSEval from @INC
Jul 14 10:52:47.955 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::HTMLEval from @INC
Jul 14 10:52:47.956 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::HeaderEval from @INC
Jul 14 10:52:47.958 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::MIMEEval from @INC
Jul 14 10:52:47.959 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::RelayEval from @INC
Jul 14 10:52:47.960 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::URIEval from @INC
Jul 14 10:52:47.960 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::WLBLEval from @INC
Jul 14 10:52:47.961 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::VBounce from @INC
Jul 14 10:52:47.961 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::ImageInfo from @INC
Jul 14 10:52:47.962 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v330.pre
Jul 14 10:52:47.962 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::FreeMail from @INC
Jul 14 10:52:47.963 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v340.pre
Jul 14 10:52:47.963 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::AskDNS from @INC
Jul 14 10:52:47.964 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v341.pre
Jul 14 10:52:47.965 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v342.pre
Jul 14 10:52:47.965 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::HashBL from @INC
Jul 14 10:52:47.967 [5520] dbg: HashBL: local tests only, disabling HashBL
Jul 14 10:52:47.967 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v343.pre
Jul 14 10:52:47.967 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v400.pre
Jul 14 10:52:47.967 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::DMARC from @INC
Jul 14 10:52:47.968 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/v401.pre
Jul 14 10:52:47.968 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/01_test_rules.pre
Jul 14 10:52:47.968 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::RelayCountry from @INC
Jul 14 10:52:47.969 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::DCC from @INC
Jul 14 10:52:47.971 [5520] dbg: dcc: local tests only, disabling DCC
Jul 14 10:52:47.971 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::TextCat from @INC
Jul 14 10:52:47.972 [5520] dbg: textcat: loading languages file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/siterules/languages
Jul 14 10:52:47.990 [5520] dbg: textcat: loaded 96 language models
Jul 14 10:52:47.991 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Shortcircuit from @INC
Jul 14 10:52:47.992 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::ASN from @INC
Jul 14 10:52:47.993 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::PhishTag from @INC
Jul 14 10:52:47.994 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::URILocalBL from @INC
Jul 14 10:52:47.995 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::PDFInfo from @INC
Jul 14 10:52:47.996 [5520] dbg: plugin: did not register Mail::SpamAssassin::Plugin::HashBL, already registered
Jul 14 10:52:47.996 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::FromNameSpoof from @INC
Jul 14 10:52:47.997 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::Phishing from @INC
Jul 14 10:52:47.997 [5520] dbg: plugin: loading Mail::SpamAssassin::Plugin::ExtractText from @INC
Jul 14 10:52:47.999 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/01_test_rules.cf
Jul 14 10:52:48.000 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/20_aux_tlds.cf
Jul 14 10:52:48.000 [5520] dbg: config: cleared tld lists
Jul 14 10:52:48.006 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/72_active.cf
Jul 14 10:52:48.006 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/99_test_default.cf
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'parse_config', priority 0
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::FreeMail=HASH(0x22b4fb0) implements 'parse_config', priority 0
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::HashBL=HASH(0x22b5730) implements 'parse_config', priority 0
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ExtractText=HASH(0x2e01ba0) implements 'parse_config', priority 0
Jul 14 10:52:48.006 [5520] info: config: failed to parse line in /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/99_test_default.cf (line 3): auto_welcomelist_path ./log/spamd_ssl.p2eaB7/user_state/auto-welcomelist
Jul 14 10:52:48.006 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/local.cf
Jul 14 10:52:48.006 [5520] dbg: config: parsing file /build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/localrules/regression_tests.cf
Jul 14 10:52:48.006 [5520] dbg: config: parsing file (post_config_text)
Jul 14 10:52:48.006 [5520] dbg: config: no description set for rule TEST_MSGID_SPAM_CAPS
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Pyzor=HASH(0x22b0cb0) implements 'finish_parsing_start', priority 0
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Razor2=HASH(0x242c478) implements 'finish_parsing_start', priority 0
Jul 14 10:52:48.006 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ReplaceTags=HASH(0x25dd660) implements 'finish_parsing_start', priority 0
Jul 14 10:52:48.006 [5520] dbg: config: finish parsing
Jul 14 10:52:48.008 [5520] dbg: config: registryboundaries: 1458 tlds loaded
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ReplaceTags=HASH(0x25dd660) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::FreeMail=HASH(0x22b4fb0) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::HashBL=HASH(0x22b5730) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::URILocalBL=HASH(0x2d9cfb0) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Phishing=HASH(0x2e17e98) implements 'finish_parsing_end', priority 0
Jul 14 10:52:48.008 [5520] dbg: replacetags: replacing tags
Jul 14 10:52:48.008 [5520] dbg: bayes: stopwords for languages enabled: en
Jul 14 10:52:48.008 [5520] dbg: FreeMail: no freemail_domains entries defined, disabling plugin
Jul 14 10:52:48.008 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'learner_new', priority 0
Jul 14 10:52:48.008 [5520] dbg: bayes: learner_new self=Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8), bayes_store_module=Mail::SpamAssassin::BayesStore::DBM
Jul 14 10:52:48.012 [5520] dbg: bayes: learner_new: got store=Mail::SpamAssassin::BayesStore::DBM=HASH(0x2ed7c40)
Jul 14 10:52:48.012 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'learner_is_scan_available', priority 0
Jul 14 10:52:48.014 [5520] dbg: bayes: no dbs present, cannot tie DB R/O: ./log/spamd_ssl.p2eaB7/user_state/bayes_toks
Jul 14 10:52:48.014 [5520] dbg: config: score set 0 chosen.
Jul 14 10:52:48.024 [5520] error: Can't locate Variable/Magic.pm in @INC (you may need to install the Variable::Magic module) (@INC entries checked: <snip>) at /nix/store/2m2kir8zvm69kxyaj0fzr3ilidm16xlv-perl5.40.0-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.40.0/B/Hooks/EndOfScope/XS.pm line 18.
Jul 14 10:52:48.024 [5520] error: Can't locate Variable/Magic.pm in @INC (you may need to install the Variable::Magic module) (@INC entries checked: <snip>) at /nix/store/2m2kir8zvm69kxyaj0fzr3ilidm16xlv-perl5.40.0-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.40.0/B/Hooks/EndOfScope/XS.pm line 18.
Jul 14 10:52:48.024 [5520] error: BEGIN failed--compilation aborted at /nix/store/2m2kir8zvm69kxyaj0fzr3ilidm16xlv-perl5.40.0-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.40.0/B/Hooks/EndOfScope/XS.pm line 18.
Jul 14 10:52:48.024 [5520] error: Can't locate Variable/Magic.pm in @INC (you may need to install the Variable::Magic module) (@INC entries checked: <snip>) at /nix/store/2m2kir8zvm69kxyaj0fzr3ilidm16xlv-perl5.40.0-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.40.0/B/Hooks/EndOfScope/XS.pm line 18.
Jul 14 10:52:48.024 [5520] error: BEGIN failed--compilation aborted at /nix/store/2m2kir8zvm69kxyaj0fzr3ilidm16xlv-perl5.40.0-B-Hooks-EndOfScope-0.26/lib/perl5/site_perl/5.40.0/B/Hooks/EndOfScope/XS.pm line 18.
Jul 14 10:52:48.024 [5520] error: Compilation failed in require at /nix/store/b844lkmafsp96d1s6daq2izkjax9v15y-perl5.40.0-Module-Runtime-0.016/lib/perl5/site_perl/5.40.0/Module/Runtime.pm line 314.
Jul 14 10:52:48.028 [5520] error: Can't locate Package/Stash/XS.pm in @INC (you may need to install the Package::Stash::XS module) (@INC entries checked: <snip>) at /nix/store/b844lkmafsp96d1s6daq2izkjax9v15y-perl5.40.0-Module-Runtime-0.016/lib/perl5/site_perl/5.40.0/Module/Runtime.pm line 314.
Jul 14 10:52:48.042 [5520] error: Can't locate Class/XSAccessor.pm in @INC (you may need to install the Class::XSAccessor module) (@INC entries checked: <snip>) at /nix/store/bir6qc1s5q5gzfxa9jzfzvlipdcpbn1b-perl5.40.0-Moo-2.005005/lib/perl5/site_perl/5.40.0/Moo/_Utils.pm line 113.
Jul 14 10:52:48.075 [5520] dbg: geodb: GeoIP2: city database not found from default locations
Jul 14 10:52:48.075 [5520] dbg: geodb: GeoIP2: country database not found from default locations
Jul 14 10:52:48.075 [5520] dbg: geodb: GeoIP2: isp database not found from default locations
Jul 14 10:52:48.075 [5520] dbg: geodb: GeoIP2: asn database not found from default locations
Jul 14 10:52:48.076 [5520] dbg: geodb: GeoIP: versions: Geo::IP 1.51, C library 1.6.12
Jul 14 10:52:48.078 [5520] dbg: geodb: database info: IP::Country::Fast country: Wed May 15 15:29:48 2013
Jul 14 10:52:48.078 [5520] dbg: ignore: test message to precompile patterns and load modules
Jul 14 10:52:48.078 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Check=HASH(0x22b48f0) implements 'compile_now_start', priority 0
Jul 14 10:52:48.078 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Shortcircuit=HASH(0x281e488) implements 'compile_now_start', priority 0
Jul 14 10:52:48.078 [5520] dbg: config: time limit 300.0 s
Jul 14 10:52:48.078 [5520] dbg: message: _decode_header from: ignore@compiling.spamassassin.taint.org
Jul 14 10:52:48.078 [5520] dbg: message: _decode_header message-id: <1752490368.07782@spamassassin_spamd_init>
Jul 14 10:52:48.078 [5520] dbg: message: main message type: text/plain
Jul 14 10:52:48.078 [5520] dbg: message: ---- MIME PARSER START ----
Jul 14 10:52:48.078 [5520] dbg: message: parsing normal part
Jul 14 10:52:48.078 [5520] dbg: message: missing type, setting previous multipart type: text/plain
Jul 14 10:52:48.078 [5520] dbg: message: storing a body to memory
Jul 14 10:52:48.078 [5520] dbg: message: ---- MIME PARSER END ----
Jul 14 10:52:48.078 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ExtractText=HASH(0x2e01ba0) implements 'post_message_parse', priority -1
Jul 14 10:52:48.078 [5520] dbg: message: no encoding detected
Jul 14 10:52:48.078 [5520] dbg: message: contains only US-ASCII characters, declared us-ascii, not decoding
Jul 14 10:52:48.078 [5520] dbg: check: pms new, time limit in 300.000 s
Jul 14 10:52:48.078 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DNSEval=HASH(0x2889c78) implements 'check_start', priority 0
Jul 14 10:52:48.078 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::PhishTag=HASH(0x2d8efa0) implements 'check_start', priority 0
Jul 14 10:52:48.079 [5520] dbg: bayes: no dbs present, cannot tie DB R/O: /build/.spamassassin5520KgMLurtmp/.spamassassin/bayes_toks
Jul 14 10:52:48.079 [5520] dbg: check: using scoreset 0 in M:S:Pms
Jul 14 10:52:48.079 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Check=HASH(0x22b48f0) implements 'check_main', priority 0
Jul 14 10:52:48.079 [5520] dbg: config: trusted_networks are not configured; it is recommended that you configure trusted_networks manually
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Spam-Relays-Trusted:
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Spam-Relays-Untrusted:
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Spam-Relays-Internal:
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Spam-Relays-External:
Jul 14 10:52:48.079 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::RelayCountry=HASH(0x22d08f8) implements 'extract_metadata', priority 0
Jul 14 10:52:48.079 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::TextCat=HASH(0x2ce13f0) implements 'extract_metadata', priority 0
Jul 14 10:52:48.079 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ASN=HASH(0x2d72f80) implements 'extract_metadata', priority 0
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Relay-Countries:
Jul 14 10:52:48.079 [5520] dbg: check: tagrun - tag RELAYCOUNTRY is now ready, value: ARY:[]
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Relay-Countries-External:
Jul 14 10:52:48.079 [5520] dbg: check: tagrun - tag RELAYCOUNTRYEXT is now ready, value: ARY:[]
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Relay-Countries-Auth:
Jul 14 10:52:48.079 [5520] dbg: check: tagrun - tag RELAYCOUNTRYAUTH is now ready, value: ARY:[]
Jul 14 10:52:48.079 [5520] dbg: metadata: X-Relay-Countries-All:
Jul 14 10:52:48.079 [5520] dbg: check: tagrun - tag RELAYCOUNTRYALL is now ready, value: ARY:[]
Jul 14 10:52:48.079 [5520] dbg: textcat: classifying, skipping: sl rm is cy eu ga fy yi sa gd lv et eo la bs lt sco
Jul 14 10:52:48.082 [5520] dbg: check: tagrun - tag TEXTCATRESULTS is now ready, value: en:57029(1.00) sv:60137(1.05) af:60776(1.07) da:61043(1.07) sk.us-ascii:62037(1.09) nl:62497(1.10) hr.us-ascii:62556(1.10) hu:62781(1.10) sr.us-ascii:62798(1.10) no:62844(1.10) id:62965(1.10) cs.iso-8859-2:63153(1.11) sk.windows-1250:63215(1.11) sk.utf-8:63215(1.11) ca:63385(1.11) ro:63831(1.12) ms:63998(1.12) pt:63998(1.12) it:64149(1.12) es:64152(1.12)
Jul 14 10:52:48.082 [5520] dbg: textcat: language possibly: en
Jul 14 10:52:48.082 [5520] dbg: textcat: X-Languages: "en", X-Languages-Length: 1342
Jul 14 10:52:48.082 [5520] dbg: asn: GeoDB ASN not available
Jul 14 10:52:48.082 [5520] dbg: dns: using local tests only, DNS not available
Jul 14 10:52:48.082 [5520] dbg: asn: DNS is not available, skipping ASN check
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag AUTHORDOMAIN is now ready, value: compiling.spamassassin.taint.org
Jul 14 10:52:48.083 [5520] dbg: metadata: X-AuthorDomain: compiling.spamassassin.taint.org
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag RELAYSTRUSTED is now ready, value:
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag RELAYSUNTRUSTED is now ready, value:
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag RELAYSINTERNAL is now ready, value:
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag RELAYSEXTERNAL is now ready, value:
Jul 14 10:52:48.083 [5520] dbg: check: tagrun - tag LANGUAGES is now ready, value: en
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::SPF=HASH(0x232ea58) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DNSEval=HASH(0x2889c78) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DMARC=HASH(0x22d0628) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Shortcircuit=HASH(0x281e488) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::PDFInfo=HASH(0x2dcf690) implements 'parsed_metadata', priority -1
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::FromNameSpoof=HASH(0x2dc45b8) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::ExtractText=HASH(0x2e01ba0) implements 'parsed_metadata', priority 0
Jul 14 10:52:48.083 [5520] dbg: pdfinfo: Identified 0 possible mime parts that need checked for PDF content
Jul 14 10:52:48.083 [5520] dbg: pdfinfo: set_tag called for PDFCOUNT: 0
Jul 14 10:52:48.083 [5520] dbg: pdfinfo: set_tag called for PDFIMGCOUNT: 0
Jul 14 10:52:48.083 [5520] dbg: spf: EnvelopeFrom header not found
Jul 14 10:52:48.083 [5520] dbg: spf: cannot get EnvelopeFrom, cannot use SPF by DNS
Jul 14 10:52:48.084 [5520] dbg: check: tagrun - tag SC is now ready, value: CODE(0x4144408)
Jul 14 10:52:48.084 [5520] dbg: check: tagrun - tag SCRULE is now ready, value: CODE(0x41445a0)
Jul 14 10:52:48.084 [5520] dbg: check: tagrun - tag SCTYPE is now ready, value: CODE(0x4144630)
Jul 14 10:52:48.084 [5520] dbg: check: check_main, time limit in 299.994 s
Jul 14 10:52:48.084 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Shortcircuit=HASH(0x281e488) implements 'have_shortcircuited', priority 0
Jul 14 10:52:48.084 [5520] dbg: check: running tests for priority: 0
Jul 14 10:52:48.084 [5520] dbg: rules: running head tests; score so far=0
Jul 14 10:52:48.084 [5520] dbg: rules: flush_evalstr (run_generic_tests) compiling 9057 chars of Mail::SpamAssassin::Plugin::Check::_head_tests_0_1
Jul 14 10:52:48.084 [5520] dbg: rules: run_generic_tests - compiling eval code: head, priority 0
Jul 14 10:52:48.084 [5520] dbg: rules: compiled head tests
Jul 14 10:52:48.085 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Shortcircuit=HASH(0x281e488) implements 'hit_rule', priority 0
Jul 14 10:52:48.085 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::PhishTag=HASH(0x2d8efa0) implements 'hit_rule', priority 0
Jul 14 10:52:48.085 [5520] dbg: rules: ran header rule __SANE_MSGID ======> got hit: "<1752490368.07782@spamassassin_spamd_init>
Jul 14 10:52:48.085 [5520] dbg: rules: [...] "
Jul 14 10:52:48.085 [5520] dbg: rules: ran header rule __HAS_MSGID ======> got hit: "<"
Jul 14 10:52:48.085 [5520] dbg: rules: ran header rule TEST_NOREALNAME ======> got hit: "ignore@compiling.spamassassin.taint.org
Jul 14 10:52:48.085 [5520] dbg: rules: [...] "
Jul 14 10:52:48.085 [5520] dbg: rules: running head_eval tests; score so far=5
Jul 14 10:52:48.085 [5520] dbg: rules: run_eval_tests - compiling eval code: 9, priority 0
Jul 14 10:52:48.085 [5520] dbg: rules: running body tests; score so far=5
Jul 14 10:52:48.085 [5520] dbg: rules: flush_evalstr (run_generic_tests) compiling 2635 chars of Mail::SpamAssassin::Plugin::Check::_body_tests_0_1
Jul 14 10:52:48.086 [5520] dbg: rules: run_generic_tests - compiling eval code: body, priority 0
Jul 14 10:52:48.086 [5520] dbg: rules: compiled body tests
Jul 14 10:52:48.088 [5520] dbg: rules: running uri tests; score so far=5
Jul 14 10:52:48.088 [5520] dbg: rules: flush_evalstr (run_generic_tests) compiling 1142 chars of Mail::SpamAssassin::Plugin::Check::_uri_tests_0_1
Jul 14 10:52:48.088 [5520] dbg: rules: run_generic_tests - compiling eval code: uri, priority 0
Jul 14 10:52:48.088 [5520] dbg: rules: compiled uri tests
Jul 14 10:52:48.088 [5520] dbg: rules: running rawbody tests; score so far=5
Jul 14 10:52:48.088 [5520] dbg: rules: flush_evalstr (run_generic_tests) compiling 327 chars of Mail::SpamAssassin::Plugin::Check::_rawbody_tests_0_1
Jul 14 10:52:48.089 [5520] dbg: rules: run_generic_tests - compiling eval code: rawbody, priority 0
Jul 14 10:52:48.089 [5520] dbg: rules: compiled rawbody tests
Jul 14 10:52:48.089 [5520] dbg: rules: running full tests; score so far=5
Jul 14 10:52:48.089 [5520] dbg: rules: flush_evalstr (run_generic_tests) compiling 356 chars of Mail::SpamAssassin::Plugin::Check::_full_tests_0_1
Jul 14 10:52:48.089 [5520] dbg: rules: run_generic_tests - compiling eval code: full, priority 0
Jul 14 10:52:48.089 [5520] dbg: rules: compiled full tests
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Pyzor=HASH(0x22b0cb0) implements 'check_tick', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Razor2=HASH(0x242c478) implements 'check_tick', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DMARC=HASH(0x22d0628) implements 'check_tick', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DCC=HASH(0x2c5d488) implements 'check_tick', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Pyzor=HASH(0x22b0cb0) implements 'check_cleanup', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Razor2=HASH(0x242c478) implements 'check_cleanup', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DMARC=HASH(0x22d0628) implements 'check_cleanup', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DCC=HASH(0x2c5d488) implements 'check_cleanup', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::FromNameSpoof=HASH(0x2dc45b8) implements 'check_cleanup', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::DCC=HASH(0x2c5d488) implements 'check_post_learn', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::PhishTag=HASH(0x2d8efa0) implements 'check_post_learn', priority 0
Jul 14 10:52:48.089 [5520] dbg: PHISHTAG: Will let this email to SpamAssassin's discretion
Jul 14 10:52:48.089 [5520] dbg: check: is spam? score=5 required=5
Jul 14 10:52:48.089 [5520] dbg: check: tests=TEST_NOREALNAME
Jul 14 10:52:48.089 [5520] dbg: check: subtests=__HAS_MSGID,__SANE_MSGID (Total Subtest Hits: 2 / Deduplicated Total Hits: 2)
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'learner_close', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Check=HASH(0x22b48f0) implements 'compile_now_finish', priority 0
Jul 14 10:52:48.089 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Shortcircuit=HASH(0x281e488) implements 'compile_now_finish', priority 0
Jul 14 10:52:48.090 [5520] dbg: learn: initializing learner
Jul 14 10:52:48.090 [5520] dbg: config: copying current conf to backup
Jul 14 10:52:48.090 [5520] info: spamd: server started on IO::Socket::SSL [127.0.0.1]:40980 (running version 4.0.1)
Jul 14 10:52:48.091 [5520] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'prefork_init', priority 0
Jul 14 10:52:48.091 [5520] info: spamd: server pid: 5520
Jul 14 10:52:48.092 [5520] info: spamd: server successfully spawned child process, pid 5542
Jul 14 10:52:48.092 [5520] dbg: prefork: child 5542: entering state 0
Jul 14 10:52:48.092 [5520] dbg: prefork: new lowest idle kid: none
Jul 14 10:52:48.092 [5542] dbg: config: global_state_dir set to /build/home/.spamassassin
Jul 14 10:52:48.092 [5542] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'spamd_child_init', priority 0
Jul 14 10:52:48.093 [5542] dbg: prefork: sysread(9) not ready, wait max 300.0 secs
Jul 14 10:52:48.093 [5520] info: spamd: server successfully spawned child process, pid 5543
Jul 14 10:52:48.093 [5520] dbg: prefork: child 5543: entering state 0
Jul 14 10:52:48.093 [5520] dbg: prefork: new lowest idle kid: none
Jul 14 10:52:48.093 [5520] dbg: prefork: child 5542: entering state 1
Jul 14 10:52:48.093 [5520] dbg: prefork: new lowest idle kid: 5542
Jul 14 10:52:48.093 [5520] dbg: prefork: child reports idle
Jul 14 10:52:48.093 [5520] info: prefork: child states: IS
Jul 14 10:52:48.093 [5543] dbg: config: global_state_dir set to /build/home/.spamassassin
Jul 14 10:52:48.094 [5543] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'spamd_child_init', priority 0
Jul 14 10:52:48.094 [5543] dbg: prefork: sysread(10) not ready, wait max 300.0 secs
Jul 14 10:52:48.094 [5520] dbg: prefork: child 5543: entering state 1
Jul 14 10:52:48.094 [5520] dbg: prefork: new lowest idle kid: 5542
Jul 14 10:52:48.094 [5520] dbg: prefork: child reports idle
Jul 14 10:52:48.094 [5520] info: prefork: child states: II
Jul 14 10:52:54.757 [5520] dbg: prefork: ordered 5542 to accept
Jul 14 10:52:54.757 [5520] dbg: prefork: sysread(8) not ready, wait max 300.0 secs
Jul 14 10:52:54.757 [5542] dbg: spamd: accept() on fd 5
Jul 14 10:52:54.759 [5520] dbg: prefork: child 5542: entering state 2
Jul 14 10:52:54.759 [5520] dbg: prefork: new lowest idle kid: 5543
Jul 14 10:52:54.760 [5542] dbg: netset:  lookup on 127.0.0.1, 1 networks, result: 1, 0.276 ms
Jul 14 10:52:54.760 [5542] info: spamd: connection from localhost [127.0.0.1]:35310 to port 40980, fd 5, TLSv1_3/TLS_AES_256_GCM_SHA384
Jul 14 10:52:54.760 [5542] dbg: info: user has changed
Jul 14 10:52:54.760 [5542] dbg: bayes: learner_new self=Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8), bayes_store_module=Mail::SpamAssassin::BayesStore::DBM
Jul 14 10:52:54.760 [5542] dbg: bayes: learner_new: got store=Mail::SpamAssassin::BayesStore::DBM=HASH(0x2f0ecf0)
Jul 14 10:52:54.760 [5542] dbg: bayes: no dbs present, cannot tie DB R/O: ./log/spamd_ssl.p2eaB7/user_state/bayes_toks
Jul 14 10:52:54.760 [5542] dbg: config: score set 0 chosen.
Jul 14 10:52:54.760 [5542] dbg: spamd: running as uid 1000
Jul 14 10:52:54.761 [5542] dbg: config: time limit 300.0 s
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header return-path: sb55sb55@yahoo.com
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header delivery-date: Mon, 19 Feb 2001 13:57:29 +0000
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header return-path: <sb55sb55@yahoo.com>
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header delivered-to: jm@netnoteinc.com
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header received: from webnote.net (mail.webnote.net [193.120.211.219]) by mail.netnoteinc.com (Postfix) with ESMTP id 09C18114095 for <jm7@netnoteinc.com>; Mon, 19 Feb 2001 13:57:29 +0000 (GMT)
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header received: from netsvr.Internet (USR-157-050.dr.cgocable.ca [24.226.157.50] (may be forged)) by webnote.net (8.9.3/8.9.3) with ESMTP id IAA29903 for <jm7@netnoteinc.com>; Sun, 18 Feb 2001 08:28:16 GMT
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header from: sb55sb123456789@yahoo.com
Jul 14 10:52:54.761 [5542] dbg: message: _decode_header received: from R00UqS18S (max1-45.losangeles.corecomm.net [216.214.106.173]) by netsvr.Internet with SMTP (Microsoft Exchange Internet Mail Service Version 5.5.2653.13) id 1429NTL5; Sun, 18 Feb 2001 03:26:12 -0500
Jul 14 10:52:54.762 [5542] dbg: message: _decode_header date: 18 Feb 01 12:29:13 AM
Jul 14 10:52:54.762 [5542] dbg: message: _decode_header message-id: <9PS291LhupY>
Jul 14 10:52:54.762 [5542] dbg: message: _decode_header subject: There yours for FREE!
Jul 14 10:52:54.762 [5542] dbg: message: _decode_header to: undisclosed-recipients:;
Jul 14 10:52:54.762 [5542] dbg: message: main message type: text/plain
Jul 14 10:52:54.762 [5542] dbg: message: ---- MIME PARSER START ----
Jul 14 10:52:54.762 [5542] dbg: message: parsing normal part
Jul 14 10:52:54.762 [5542] dbg: message: missing type, setting previous multipart type: text/plain
Jul 14 10:52:54.762 [5542] dbg: message: storing a body to memory
Jul 14 10:52:54.762 [5542] dbg: message: ---- MIME PARSER END ----
Jul 14 10:52:54.762 [5542] dbg: message: no encoding detected
Jul 14 10:52:54.762 [5542] dbg: message: contains only US-ASCII characters, declared us-ascii, not decoding
Jul 14 10:52:54.762 [5542] info: spamd: processing message <9PS291LhupY> for nixbld:1000
Jul 14 10:52:54.762 [5542] dbg: check: pms new, time limit in 299.997 s
Jul 14 10:52:54.763 [5542] dbg: bayes: no dbs present, cannot tie DB R/O: ./log/spamd_ssl.p2eaB7/user_state/bayes_toks
Jul 14 10:52:54.763 [5542] dbg: check: using scoreset 0 in M:S:Pms
Jul 14 10:52:54.763 [5542] dbg: config: trusted_networks are not configured; it is recommended that you configure trusted_networks manually
Jul 14 10:52:54.763 [5542] dbg: received-header: parsed as [ ip=193.120.211.219 rdns=mail.webnote.net helo=webnote.net by=mail.netnoteinc.com ident= envfrom= intl=0 id=09C18114095 auth= msa=0 ]
Jul 14 10:52:54.763 [5542] dbg: received-header: do not trust any hosts from here on
Jul 14 10:52:54.763 [5542] dbg: received-header: relay 193.120.211.219 trusted? no internal? no msa? no
Jul 14 10:52:54.763 [5542] dbg: received-header: parsed as [ ip=24.226.157.50 rdns=USR-157-050.dr.cgocable.ca helo=netsvr.Internet by=webnote.net ident= envfrom= intl=0 id=IAA29903 auth= msa=0 ]
Jul 14 10:52:54.764 [5542] dbg: received-header: relay 24.226.157.50 trusted? no internal? no msa? no
Jul 14 10:52:54.764 [5542] dbg: received-header: parsed as [ ip=216.214.106.173 rdns=max1-45.losangeles.corecomm.net helo=R00UqS18S by=netsvr.Internet ident= envfrom= intl=0 id=1429NTL5 auth= msa=0 ]
Jul 14 10:52:54.764 [5542] dbg: received-header: relay 216.214.106.173 trusted? no internal? no msa? no
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Spam-Relays-Trusted:
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Spam-Relays-Untrusted: [ ip=193.120.211.219 rdns=mail.webnote.net helo=webnote.net by=mail.netnoteinc.com ident= envfrom= intl=0 id=09C18114095 auth= msa=0 ] [ ip=24.226.157.50 rdns=USR-157-050.dr.cgocable.ca helo=netsvr.Internet by=webnote.net ident= envfrom= intl=0 id=IAA29903 auth= msa=0 ] [ ip=216.214.106.173 rdns=max1-45.losangeles.corecomm.net helo=R00UqS18S by=netsvr.Internet ident= envfrom= intl=0 id=1429NTL5 auth= msa=0 ]
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Spam-Relays-Internal:
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Spam-Relays-External: [ ip=193.120.211.219 rdns=mail.webnote.net helo=webnote.net by=mail.netnoteinc.com ident= envfrom= intl=0 id=09C18114095 auth= msa=0 ] [ ip=24.226.157.50 rdns=USR-157-050.dr.cgocable.ca helo=netsvr.Internet by=webnote.net ident= envfrom= intl=0 id=IAA29903 auth= msa=0 ] [ ip=216.214.106.173 rdns=max1-45.losangeles.corecomm.net helo=R00UqS18S by=netsvr.Internet ident= envfrom= intl=0 id=1429NTL5 auth= msa=0 ]
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYSUNTRUSTEDREVIP is now ready, value: ARY:[219.211.120.193,50.157.226.24,173.106.214.216]
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYSEXTERNALREVIP is now ready, value: ARY:[219.211.120.193,50.157.226.24,173.106.214.216]
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Relay-Countries: IE CA US
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYCOUNTRY is now ready, value: ARY:[IE,CA,US]
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Relay-Countries-External: IE CA US
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYCOUNTRYEXT is now ready, value: ARY:[IE,CA,US]
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Relay-Countries-Auth:
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYCOUNTRYAUTH is now ready, value: ARY:[]
Jul 14 10:52:54.764 [5542] dbg: metadata: X-Relay-Countries-All: IE CA US
Jul 14 10:52:54.764 [5542] dbg: check: tagrun - tag RELAYCOUNTRYALL is now ready, value: ARY:[IE,CA,US]
Jul 14 10:52:54.764 [5542] dbg: textcat: classifying, skipping: cy eu is rm sl yi fy ga gd lv sa lt sco bs la eo et
Jul 14 10:52:54.770 [5542] dbg: check: tagrun - tag TEXTCATRESULTS is now ready, value: en:86639(1.00) ro:110740(1.28) da:111713(1.29) af:111866(1.29) nl:112307(1.30) es:112486(1.30) it:112585(1.30) fr:112811(1.30) ca:113054(1.30) de:113958(1.32) pt:114730(1.32) sv:115479(1.33) no:116833(1.35) sk.us-ascii:118093(1.36) cs.iso-8859-2:119898(1.38) fi:120113(1.39) hu:121046(1.40) sr.us-ascii:121630(1.40) sk.windows-1250:122308(1.41) sk.utf-8:122308(1.41)
Jul 14 10:52:54.770 [5542] dbg: textcat: language possibly: en
Jul 14 10:52:54.770 [5542] dbg: textcat: X-Languages: "en", X-Languages-Length: 2221
Jul 14 10:52:54.770 [5542] dbg: asn: GeoDB ASN not available
Jul 14 10:52:54.770 [5542] dbg: asn: DNS is not available, skipping ASN check
Jul 14 10:52:54.771 [5542] dbg: message: using Return-Path header as EnvelopeFrom: 'sb55sb55@yahoo.com'
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag SENDERDOMAIN is now ready, value: yahoo.com
Jul 14 10:52:54.771 [5542] dbg: metadata: X-SenderDomain: yahoo.com
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag AUTHORDOMAIN is now ready, value: yahoo.com
Jul 14 10:52:54.771 [5542] dbg: metadata: X-AuthorDomain: yahoo.com
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag RELAYSTRUSTED is now ready, value:
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag RELAYSUNTRUSTED is now ready, value: [ ip=193.120.211.219 rdns=mail.webnote.net helo=webnote.net by=mail.netnoteinc.com ident= envfrom= intl=0 id=09C18114095 auth= msa=0 ] [ ip=24.226.157.50 rdns=USR-157-050.dr.cgocable.ca helo=netsvr.Internet by=webnote.net ident= envfrom= intl=0 id=IAA29903 auth= msa=0 ] [ ip=216.214.106.173 rdns=max1-45.losangeles.corecomm.net helo=R00UqS18S by=netsvr.Internet ident= envfrom= intl=0 id=1429NTL5 auth= msa=0 ]
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag RELAYSINTERNAL is now ready, value:
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag RELAYSEXTERNAL is now ready, value: [ ip=193.120.211.219 rdns=mail.webnote.net helo=webnote.net by=mail.netnoteinc.com ident= envfrom= intl=0 id=09C18114095 auth= msa=0 ] [ ip=24.226.157.50 rdns=USR-157-050.dr.cgocable.ca helo=netsvr.Internet by=webnote.net ident= envfrom= intl=0 id=IAA29903 auth= msa=0 ] [ ip=216.214.106.173 rdns=max1-45.losangeles.corecomm.net helo=R00UqS18S by=netsvr.Internet ident= envfrom= intl=0 id=1429NTL5 auth= msa=0 ]
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag LANGUAGES is now ready, value: en
Jul 14 10:52:54.771 [5542] dbg: pdfinfo: Identified 0 possible mime parts that need checked for PDF content
Jul 14 10:52:54.771 [5542] dbg: pdfinfo: set_tag called for PDFCOUNT: 0
Jul 14 10:52:54.771 [5542] dbg: pdfinfo: set_tag called for PDFIMGCOUNT: 0
Jul 14 10:52:54.771 [5542] dbg: spf: EnvelopeFrom not found in first external Received header
Jul 14 10:52:54.771 [5542] dbg: spf: found EnvelopeFrom 'sb55sb55@yahoo.com' from header
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag SC is now ready, value: CODE(0x42ff4e0)
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag SCRULE is now ready, value: CODE(0x425f860)
Jul 14 10:52:54.771 [5542] dbg: check: tagrun - tag SCTYPE is now ready, value: CODE(0x430e268)
Jul 14 10:52:54.771 [5542] dbg: check: check_main, time limit in 299.988 s
Jul 14 10:52:54.771 [5542] dbg: check: running tests for priority: 0
Jul 14 10:52:54.771 [5542] dbg: rules: running head tests; score so far=0
Jul 14 10:52:54.771 [5542] dbg: rules: ran header rule INVALID_DATE ======> got hit: "<negative match>"
Jul 14 10:52:54.771 [5542] dbg: rules: ran header rule __HAS_MSGID ======> got hit: "<"
Jul 14 10:52:54.771 [5542] dbg: rules: ran header rule TEST_NOREALNAME ======> got hit: "sb55sb123456789@yahoo.com
Jul 14 10:52:54.771 [5542] dbg: rules: [...] "
Jul 14 10:52:54.771 [5542] dbg: rules: ran header rule TEST_ENDSNUMS ======> got hit: "b123456789@"
Jul 14 10:52:54.771 [5542] dbg: rules: ran header rule TEST_INVALID_DATE ======> got hit: "<negative match>"
Jul 14 10:52:54.771 [5542] dbg: rules: running head_eval tests; score so far=17.303
Jul 14 10:52:54.772 [5542] dbg: rules: ran eval rule TEST_FORGED_YAHOO_RCVD ======> got hit (1)
Jul 14 10:52:54.772 [5542] dbg: rules: running body tests; score so far=22.303
Jul 14 10:52:54.772 [5542] dbg: rules: ran body rule TEST_EXCUSE_12 ======> got hit: "this message has reached you in error"
Jul 14 10:52:54.772 [5542] dbg: rules: ran body rule TEST_EXCUSE_4 ======> got hit: "To be removed please"
Jul 14 10:52:54.772 [5542] dbg: uri: canonicalizing parsed uri: http://209.61.190.180
Jul 14 10:52:54.773 [5542] dbg: uri: cleaned uri: http://209.61.190.180
Jul 14 10:52:54.773 [5542] dbg: uri: added host: 209.61.190.180 domain: 209.61.190.180
Jul 14 10:52:54.773 [5542] dbg: rules: running uri tests; score so far=32.303
Jul 14 10:52:54.773 [5542] dbg: rules: ran uri rule TEST_NORMAL_HTTP_TO_IP ======> got hit: "http://209.61.190.180"
Jul 14 10:52:54.773 [5542] dbg: rules: running rawbody tests; score so far=37.303
Jul 14 10:52:54.773 [5542] dbg: rules: running full tests; score so far=37.303
Jul 14 10:52:54.773 [5542] dbg: rules: ran meta rule INVALID_MSGID ======> got hit (1)
Jul 14 10:52:54.774 [5542] dbg: plugin: Mail::SpamAssassin::Plugin::AutoLearnThreshold=HASH(0x22b0de8) implements 'autolearn_discriminator', priority 0
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: currently using scoreset 0
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding header points 2.303 (INVALID_DATE)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding header points 5 (TEST_NOREALNAME)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding header points 5 (TEST_ENDSNUMS)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding header points 5 (TEST_INVALID_DATE)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding header points 5 (TEST_FORGED_YAHOO_RCVD)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding body points 5 (TEST_EXCUSE_12)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding body points 5 (TEST_EXCUSE_4)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding body points 5 (TEST_NORMAL_HTTP_TO_IP)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: adding 2.999 header and 0.000 body points, 3/0 ratio (INVALID_MSGID)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: message score: 40.302, computed score for autolearn: 40.302
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn? ham=0.1, spam=12, body-points=15, head-points=25.302, learned-points=0
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn: autolearn_force not flagged for a rule. Body Only Points: 15 (3 req'd) / Head Only Points: 25.302 (3 req'd)
Jul 14 10:52:54.774 [5542] dbg: learn: auto-learn? yes, spam (40.302 > 12) autolearn_force=no
Jul 14 10:52:54.774 [5542] dbg: learn: initializing learner
Jul 14 10:52:54.774 [5542] dbg: learn: learning spam
Jul 14 10:52:54.774 [5542] dbg: check: pms new, time limit in 299.985 s
Jul 14 10:52:54.774 [5542] dbg: plugin: Mail::SpamAssassin::Plugin::WLBLEval=HASH(0x2a2fd08) implements 'check_wb_list', priority 0
Jul 14 10:52:54.775 [5542] dbg: message: using Return-Path header as EnvelopeFrom: 'sb55sb55@yahoo.com'
Jul 14 10:52:54.775 [5542] dbg: eval: all '*From' addrs: sb55sb123456789@yahoo.com sb55sb55@yahoo.com
Jul 14 10:52:54.775 [5542] dbg: eval: all '*To' addrs: jm7@netnoteinc.com jm@netnoteinc.com
Jul 14 10:52:54.775 [5542] dbg: plugin: Mail::SpamAssassin::Plugin::Bayes=HASH(0x22b49f8) implements 'learn_message', priority 0
Jul 14 10:52:54.775 [5542] dbg: check: pms new, time limit in 299.984 s
Jul 14 10:52:54.775 [5542] dbg: uri: canonicalizing parsed uri: http://209.61.190.180
Jul 14 10:52:54.775 [5542] dbg: uri: cleaned uri: http://209.61.190.180
Jul 14 10:52:54.775 [5542] dbg: uri: added host: 209.61.190.180 domain: 209.61.190.180
Jul 14 10:52:54.776 [5542] dbg: locker: mode is 600
Jul 14 10:52:54.777 [5542] dbg: locker: safe_lock: created ./log/spamd_ssl.p2eaB7/user_state/bayes.lock.localhost.5542
Jul 14 10:52:54.777 [5542] dbg: locker: safe_lock: trying to get lock on ./log/spamd_ssl.p2eaB7/user_state/bayes with 0 retries
Jul 14 10:52:54.777 [5542] dbg: locker: safe_lock: link to ./log/spamd_ssl.p2eaB7/user_state/bayes.lock: link ok
Jul 14 10:52:54.777 [5542] dbg: bayes: tie-ing to DB file R/W ./log/spamd_ssl.p2eaB7/user_state/bayes_toks
Jul 14 10:52:54.777 [5542] dbg: bayes: tie-ing to DB file R/W ./log/spamd_ssl.p2eaB7/user_state/bayes_seen
Jul 14 10:52:54.777 [5542] dbg: bayes: new db, set db version 3 and 0 tokens
Jul 14 10:52:54.777 [5542] dbg: message: pristine body digest: ce9714efb51df3919be6924056648bf707e9f288
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'there' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'yours' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'for' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'that' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'this' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'work' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'the' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'long' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'first' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'and' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'you' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'can' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'before' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'hash' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'why' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'not' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'actually' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'has' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'another' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'now' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'have' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'http' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'mailing' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'done' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'reached' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'mail' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'with' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'one' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'offer' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'most' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'available' because it's in stopword list for language 'en'
Jul 14 10:52:54.778 [5542] dbg: bayes: skipped token 'without' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'Money' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'more' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'overall' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'your' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'about' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'all-natural' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'any' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'other' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: tokenized body: 284 tokens
Jul 14 10:52:54.779 [5542] dbg: bayes: tokenized uri: 2 tokens
Jul 14 10:52:54.779 [5542] dbg: bayes: tokenized invisible: 0 tokens
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'USR-157-050.dr.cgocable.ca' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'forged' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'webnote.net' because it's in stopword list for language 'en'
Jul 14 10:52:54.779 [5542] dbg: bayes: skipped token 'jm7@netnoteinc.com' because it's in stopword list for language 'en'
Jul 14 10:52:54.780 [5542] dbg: bayes: skipped token 'mail.webnote.net' because it's in stopword list for language 'en'
Jul 14 10:52:54.780 [5542] dbg: bayes: skipped token 'mail.netnoteinc.com' because it's in stopword list for language 'en'
Jul 14 10:52:54.780 [5542] dbg: bayes: tokenized header: 55 tokens
Jul 14 10:52:54.782 [5542] dbg: bayes: learned '71f849915d7e469ddc1890cd8175f6876843f99e@sa_generated', atime: 982591049
Jul 14 10:52:54.782 [5542] dbg: bayes: untie-ing
Jul 14 10:52:54.782 [5542] dbg: bayes: files locked, now unlocking lock
Jul 14 10:52:54.782 [5542] dbg: locker: safe_unlock: unlink ./log/spamd_ssl.p2eaB7/user_state/bayes.lock
Jul 14 10:52:54.782 [5542] dbg: learn: initializing learner
Jul 14 10:52:54.782 [5542] dbg: PHISHTAG: Will let this email to SpamAssassin's discretion
Jul 14 10:52:54.782 [5542] dbg: check: is spam? score=40.302 required=5
Jul 14 10:52:54.782 [5542] dbg: check: tests=INVALID_DATE,INVALID_MSGID,TEST_ENDSNUMS,TEST_EXCUSE_12,TEST_EXCUSE_4,TEST_FORGED_YAHOO_RCVD,TEST_INVALID_DATE,TEST_NOREALNAME,TEST_NORMAL_HTTP_TO_IP
Jul 14 10:52:54.782 [5542] dbg: check: subtests=__HAS_MSGID (Total Subtest Hits: 1 / Deduplicated Total Hits: 1)
Jul 14 10:52:54.782 [5542] dbg: check: tagrun - tag REMOTEHOSTNAME is now ready, value: localhost
Jul 14 10:52:54.782 [5542] dbg: check: tagrun - tag REMOTEHOSTADDR is now ready, value: 127.0.0.1
Jul 14 10:52:54.783 [5542] dbg: markup: mime_encode_header: SpamAssassin 4.0.1 (2024-03-26) on localhost
Jul 14 10:52:54.783 [5542] dbg: markup: mime_encode_header: YES
Jul 14 10:52:54.783 [5542] dbg: markup: mime_encode_header: ****************************************
Jul 14 10:52:54.783 [5542] dbg: markup: mime_encode_header: Yes, score=40.3 required=5.0 tests=INVALID_DATE,INVALID_MSGID,
Jul 14 10:52:54.783 [5542] dbg: markup: [...] \tTEST_ENDSNUMS,TEST_EXCUSE_12,TEST_EXCUSE_4,TEST_FORGED_YAHOO_RCVD,
Jul 14 10:52:54.783 [5542] dbg: markup: [...] \tTEST_INVALID_DATE,TEST_NOREALNAME,TEST_NORMAL_HTTP_TO_IP
Jul 14 10:52:54.783 [5542] dbg: markup: [...] \tautolearn=spam autolearn_force=no version=4.0.1
Jul 14 10:52:54.783 [5542] info: spamd: identified spam (40.3/5.0) for nixbld:1000 in 0.0 seconds, 3138 bytes.
Jul 14 10:52:54.783 [5542] info: spamd: result: Y 40 - INVALID_DATE,INVALID_MSGID,TEST_ENDSNUMS,TEST_EXCUSE_12,TEST_EXCUSE_4,TEST_FORGED_YAHOO_RCVD,TEST_INVALID_DATE,TEST_NOREALNAME,TEST_NORMAL_HTTP_TO_IP scantime=0.0,size=3138,user=nixbld,uid=1000,required_score=5.0,rhost=localhost,raddr=127.0.0.1,rport=35310,mid=<9PS291LhupY>,autolearn=spam autolearn_force=no,shortcircuit=no
Jul 14 10:52:54.783 [5542] dbg: config: copying current conf from backup
Jul 14 10:52:54.784 [5520] info: spamd: server killed by SIGTERM, shutting down
`</pre>
