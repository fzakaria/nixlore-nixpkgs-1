From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Migrate from PCRE to PCRE2
Date: Sat, 16 Nov 2024 07:12:12 +0000
Message-ID: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCRE2 was released in 2015. The original PCRE is end‐of‐life and will not receive further bug fixes. Debian [decided to remove it years ago](https://lists.debian.org/debian-devel/2021/11/msg00176.html) (they called their original‐PCRE package `pcre3` for historical reasons), [filed mass bug reports](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=999930) against packages still using it, and it has been gone entirely since the release of Bookworm last year. We should follow suit, upgrading packages to PCRE2 where possible and considering dropping obsolete software that won’t get updated to a supported version, especially if it processes untrusted input.

## Issues and PRs

* https://github.com/NixOS/nixpkgs/pull/355989
* https://github.com/NixOS/nixpkgs/pull/356690
* https://github.com/NixOS/nixpkgs/pull/356976

## Action items

- [x] factor-lang-0_99 @spacefrogg https://github.com/NixOS/nixpkgs/pull/573955
- [x] factor-lang @spacefrogg @vrthra https://github.com/NixOS/nixpkgs/pull/573955
- [ ] gforth (via swig fork hacks) @rafaelrc7 https://github.com/NixOS/nixpkgs/pull/578893
- [x] nim-unwrapped @eclairevoyant @Eveeifyeve @daylinmorgan https://github.com/NixOS/nixpkgs/pull/578899
- [ ] ocaml-pcre @vbmithr https://github.com/NixOS/nixpkgs/pull/578893
- [ ] python3Packages.hyperscan *unmaintained* https://github.com/NixOS/nixpkgs/pull/578893
- [ ] trafficserver @midchildan https://github.com/NixOS/nixpkgs/pull/578893 (version 9 is incompatible, PR for version 10 https://github.com/NixOS/nixpkgs/pull/474177) 

## Blocked on upstream

## Resolved items
- [x] atheme https://github.com/NixOS/nixpkgs/pull/525737
- [x] blendfarm @gador https://github.com/NixOS/nixpkgs/pull/526324
- [x] chow-phaser @magnetophon https://github.com/NixOS/nixpkgs/pull/526900
- [x] chow-tape-model @magnetophon https://github.com/NixOS/nixpkgs/pull/526900
- [x] classads *unmaintained*: https://github.com/NixOS/nixpkgs/pull/536076
- [x] clementine @ttuegel https://github.com/NixOS/nixpkgs/pull/525948
- [x] clisp @7c6f434c @Uthar @hraban @lukego @nagy https://github.com/NixOS/nixpkgs/pull/526532
- [x] cppcms @juliendehos https://github.com/NixOS/nixpkgs/pull/526694
- [x] cppcheck @fliiiix https://github.com/NixOS/nixpkgs/pull/576448
- [x] dolphin-emu-primehack *unmaintained*: https://github.com/NixOS/nixpkgs/pull/536091
- [x] falcon @pSub https://github.com/NixOS/nixpkgs/pull/532470
- [x] flightgear (via openscenegraph fork) @7c6f434c @kirillrdy @philocalyst @aanderse  https://github.com/NixOS/nixpkgs/pull/545043
- [x] freeswitch @MikaelFangel https://github.com/NixOS/nixpkgs/pull/533889
- [x] haskellPackages.pcre-light @NixOS/haskell [non-blocking](https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-4948385063)
- [x] haskellPackages.regex-pcre @NixOS/haskell [non-blocking](https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-4948385063)
- [x] ivan *unmaintained* https://github.com/Attnam/ivan/pull/661#issuecomment-5141963033
- [x] HybridReverb2 @magnetophon https://github.com/NixOS/nixpkgs/pull/526900
- [x] hyperscan @avnik https://github.com/NixOS/nixpkgs/pull/544972
- [x] hyprpaper @fufexan https://github.com/NixOS/nixpkgs/pull/526014
- [x] i3-rounded @skulldogged https://github.com/NixOS/nixpkgs/pull/541376
- [x] igprof @ktf https://github.com/igprof/igprof/pull/125 https://github.com/NixOS/nixpkgs/pull/544783
- [x] infamousplugins @magnetophon https://github.com/NixOS/nixpkgs/pull/526900
- [x] io @7c6f434c https://github.com/NixOS/nixpkgs/pull/544903
- [x] kermit-terminal *unmaintained* https://github.com/NixOS/nixpkgs/pull/532565 https://github.com/NixOS/nixpkgs/pull/544903
- [x] libgaminggear *unmaintained* https://github.com/NixOS/nixpkgs/pull/544903
- [x] libmirage @bendlas
- [x] libretro-dolphin @thiagokokada https://github.com/NixOS/nixpkgs/pull/529454
- [x] lightdm-enso-os-greeter @eadwu https://github.com/NixOS/nixpkgs/pull/543492
- [x] lightspark @jchv https://github.com/NixOS/nixpkgs/pull/526433
- [x] luastatus @kashw2 https://github.com/NixOS/nixpkgs/pull/525938
- [x] lxqt-panel @romildo https://github.com/NixOS/nixpkgs/pull/525921
- [x] lxqt-runnerl @romildo https://github.com/NixOS/nixpkgs/pull/525921
- [x] maliit-framework *unmaintained* #526427
- [x] mdh (chickenPackages) @corngood @nagy @konst-aa https://github.com/NixOS/nixpkgs/pull/541415
- [x] memtier-benchmark @thoughtpolice https://github.com/NixOS/nixpkgs/pull/517412
- [x] min *unmaintained* https://github.com/NixOS/nixpkgs/pull/531896
- [x] mkbootimage @fsagbuya https://github.com/NixOS/nixpkgs/pull/526964
- [x] mudlet https://github.com/NixOS/nixpkgs/pull/517599
- [x] nextcloud-client @SuperSandro2000 #524040
- [x] nimmm @joachimschmidt557 https://github.com/NixOS/nixpkgs/pull/526015
- [x] nimmm @joachimschmidt557 (oversight in #526015, pcre is still referenced)
- [x] nrpl @peterhoeg https://github.com/NixOS/nixpkgs/pull/535155
- [x] obconf-qt @romildo https://github.com/NixOS/nixpkgs/pull/544903
- [x] omxplayer *unmaintained* https://github.com/NixOS/nixpkgs/pull/545162
- [x] openroad @trepetti @hzeller https://github.com/NixOS/nixpkgs/pull/536353
- [x] openscenegraph @aanderse @7c6f434c https://github.com/NixOS/nixpkgs/pull/545154
- [x] openxray @OPNA2608 https://github.com/NixOS/nixpkgs/pull/544990
- [x] orca-slicer @ovlach @pinpox  @liberodark  @zhaofengli https://github.com/NixOS/nixpkgs/pull/525941
- [x] pcre-cpp https://github.com/NixOS/nixpkgs/pull/576432
  - [x] kodi https://github.com/NixOS/nixpkgs/pull/576115
- [x] pfixtools @jerith666 https://github.com/NixOS/nixpkgs/pull/553098
- [x] pike @siraben https://github.com/nixos/nixpkgs/pull/547363
- [x] pnmixer @romildo https://github.com/NixOS/nixpkgs/pull/534134
- [x] polybar @afldcr @moni-dz https://github.com/NixOS/nixpkgs/pull/533990
- [x] pothos *unmaintained* https://github.com/NixOS/nixpkgs/pull/532766
- [x] pplatex @doronbehar - unresolved upstream issue: https://github.com/stefanhepp/pplatex/issues/26 https://github.com/NixOS/nixpkgs/pull/564261
- [x] pulseview @bjornfor @vifino https://github.com/NixOS/nixpkgs/pull/525883
- [x] python3Packages.ifcopenshell @autra https://github.com/NixOS/nixpkgs/pull/526080
- [x] qstopmotion *unmaintained* https://github.com/NixOS/nixpkgs/pull/525884
- [x] qtox @akaWolf @peterhoeg https://github.com/NixOS/nixpkgs/pull/526438
- [x] rcon @f4814 https://github.com/NixOS/nixpkgs/pull/533273 https://github.com/NixOS/nixpkgs/pull/544903
- [x] rdup @sternenseemann (already implemented, but release is missing, see https://github.com/miekg/rdup/issues/52) https://github.com/NixOS/nixpkgs/pull/534126
- [x] renderdoc @pbsds @ShyAssassin #527337
- [x] rewritefs @rnhmjoj https://github.com/sloonz/rewritefs/pull/16 https://github.com/NixOS/nixpkgs/pull/557867
- [x] rnnoise-plugin @PanAeon @henrikolsson  @Sciencentistguy https://github.com/NixOS/nixpkgs/pull/533267
- [x] rspamd @avnik @fpletz @nlewo https://github.com/NixOS/nixpkgs/pull/544972
- [x] sayonara @deepfire https://github.com/NixOS/nixpkgs/pull/532653 https://github.com/NixOS/nixpkgs/pull/544903
- [x] shadowsocks-libev ~~*unmaintained*~~ https://github.com/NixOS/nixpkgs/pull/529546
- [x] silver-searcher https://github.com/NixOS/nixpkgs/pull/525743
- [x] simh *unmaintained* https://github.com/NixOS/nixpkgs/pull/528820
- [x] smuview @vifino https://github.com/NixOS/nixpkgs/pull/532649
- [x] sngrep @JorisE https://github.com/NixOS/nixpkgs/pull/532644
- [x] solvespace @edef1c https://github.com/NixOS/nixpkgs/pull/529235
- [x] sunshine @devusb @ap-1 https://github.com/NixOS/nixpkgs/pull/525943
- [x] synergy @talyz https://github.com/NixOS/nixpkgs/pull/532627 https://github.com/NixOS/nixpkgs/pull/544932
- [x] taterclient-ddnet @BlaiZephyr  @theobori
- [x] ted @obadz https://github.com/NixOS/nixpkgs/pull/532622
- [x] tenacity https://github.com/NixOS/nixpkgs/pull/525916
- [x] tengine @Izorkin https://github.com/NixOS/nixpkgs/pull/532597
- [x] the-foundation @sikmir #529545
- [x] tiscamera @jraygauthier https://github.com/NixOS/nixpkgs/pull/532594 https://github.com/NixOS/nixpkgs/pull/544903
- [x] transmission_4 *unmaintained* https://github.com/NixOS/nixpkgs/pull/525948
- [x] varnish60 https://github.com/NixOS/nixpkgs/pull/525499
- [x] vdr-epgsearch @ck3d https://github.com/NixOS/nixpkgs/pull/525851
- [x] vectorscan @tnias @vlaci https://github.com/NixOS/nixpkgs/pull/525974
- [x] vimpc @pSub https://github.com/NixOS/nixpkgs/pull/528812
- [x] wesnoth-devel https://github.com/NixOS/nixpkgs/pull/525903
- [x] wesnoth https://github.com/NixOS/nixpkgs/pull/525903
- [x] wml @Prince213 https://github.com/NixOS/nixpkgs/pull/526143
- [x] xautoclick #525729
- [x] xneur @7c6f434c https://github.com/NixOS/nixpkgs/pull/528750
- [x] xournalpp @iedame @sikmir https://github.com/NixOS/nixpkgs/pull/525948
- [x] yoshimi *unmaintained* https://github.com/NixOS/nixpkgs/pull/526463
- [x] zabbix-agent2 @aanderse @bstanderline https://github.com/NixOS/nixpkgs/pull/526066
- [x] zabbix-agent  @bstanderline @mmahut @PsyanticY https://github.com/NixOS/nixpkgs/pull/526066
- [x] zabbix-proxy @bstanderline @mmahut https://github.com/NixOS/nixpkgs/pull/526066
- [x] zabbix-server @bstanderline @mmahut  @PsyanticY https://github.com/NixOS/nixpkgs/pull/526066
- [x] zoneminder https://github.com/NixOS/nixpkgs/pull/525753
- [x] crossfire-client @ToxicFrog https://github.com/NixOS/nixpkgs/pull/547280
- [x] lemminx @tricktron https://github.com/NixOS/nixpkgs/pull/545764
- [x] libmodsecurity @Izorkin https://github.com/NixOS/nixpkgs/pull/533064
- [x] modsecurity_standalone *unmaintained* https://github.com/NixOS/nixpkgs/pull/545558
- [x] sonarlint-rs @tricktron @cizordj https://github.com/NixOS/nixpkgs/pull/545879
- [x] springlobby @qknight  https://github.com/NixOS/nixpkgs/pull/545825
- [x] ldmud (unfree) @cpu #548502 
- [x] leafnode *unmaintained* #548068
- [x] fwts @tadfisher https://github.com/NixOS/nixpkgs/pull/505060
- [x] luaPackages.lrexlib-pcre @khaneliman #548558
- [x] far2l @hypersw https://github.com/NixOS/nixpkgs/pull/543477
- [x] proxysql *unmaintained* https://github.com/NixOS/nixpkgs/pull/554065
- [x] monotone @7c6f434c https://github.com/NixOS/nixpkgs/pull/549719
- [x] libr3 *unmaintained* https://github.com/NixOS/nixpkgs/pull/526145 https://github.com/NixOS/nixpkgs/pull/563264
- [x] jiten (unfree) @obfusk https://github.com/NixOS/nixpkgs/pull/567342

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356387
