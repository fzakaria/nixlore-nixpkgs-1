From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: use HTTPS sources where possible
Date: Wed, 09 Jul 2025 16:44:28 +0000
Message-ID: <423837.patch.54990b8ebece@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837/commits/54990b8ebeceaa61a507623513ffc6af03ab4ced
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where possible, switch to HTTPS if and only if:
1. Server responds to HTTPS, file(s) available at the same path
2. HTTPS certificate was valid and current at the time I tested
3. Existing hash matches exactly the content served over HTTPS
4. For any modified .nix file, I ran the associated package build

THIS COMMIT IS INTENDED FOR PRIMING THE NIX STORE BEFORE TESTING
THE NEXT COMMIT. THIS COMMIT SHOULD NOT BE IN THE FINAL MERGE.
---
 pkgs/applications/audio/chuck/default.nix     |  4 +--
 .../audio/vorbis-tools/default.nix            |  4 +--
 .../applications/editors/texmaker/default.nix |  4 +--
 .../emulators/kega-fusion/default.nix         |  8 ++---
 pkgs/applications/misc/ding/default.nix       |  4 +--
 pkgs/applications/misc/mkgmap/deps.nix        |  8 ++---
 .../networking/browsers/netsurf/browser.nix   |  4 +--
 .../browsers/netsurf/buildsystem.nix          |  4 +--
 .../networking/browsers/netsurf/libcss.nix    |  4 +--
 .../networking/browsers/netsurf/libdom.nix    |  4 +--
 .../networking/browsers/netsurf/libhubbub.nix |  4 +--
 .../networking/browsers/netsurf/libnsbmp.nix  |  4 +--
 .../networking/browsers/netsurf/libnsfb.nix   |  4 +--
 .../networking/browsers/netsurf/libnsgif.nix  |  4 +--
 .../networking/browsers/netsurf/libnslog.nix  |  4 +--
 .../networking/browsers/netsurf/libnspsl.nix  |  4 +--
 .../browsers/netsurf/libnsutils.nix           |  4 +--
 .../browsers/netsurf/libparserutils.nix       |  4 +--
 .../browsers/netsurf/libsvgtiny.nix           |  4 +--
 .../browsers/netsurf/libutf8proc.nix          |  4 +--
 .../browsers/netsurf/libwapcaplet.nix         |  4 +--
 .../networking/browsers/netsurf/nsgenbind.nix |  4 +--
 .../mailreaders/notmuch/muchsync.nix          |  4 +--
 pkgs/applications/radio/wsjtx/default.nix     |  4 +--
 .../science/chemistry/marvin/default.nix      |  4 +--
 .../science/electronics/bitscope/packages.nix | 32 +++++++++----------
 .../science/geometry/tetgen/default.nix       |  4 +--
 .../science/logic/abella/default.nix          |  4 +--
 .../science/logic/klee/klee-uclibc.nix        |  4 +--
 .../science/logic/spass/default.nix           |  4 +--
 .../science/logic/statverif/default.nix       |  4 +--
 .../rxvt-unicode/default.nix                  |  4 +--
 .../window-managers/evilwm/default.nix        |  4 +--
 pkgs/by-name/_9/_915resolution/package.nix    |  4 +--
 pkgs/by-name/ac/ace-of-penguins/package.nix   |  4 +--
 pkgs/by-name/ac/actkbd/package.nix            |  4 +--
 pkgs/by-name/al/alchemy/package.nix           |  4 +--
 pkgs/by-name/am/AMB-plugins/package.nix       |  4 +--
 pkgs/by-name/ar/argus-clients/package.nix     |  4 +--
 pkgs/by-name/ar/arj/package.nix               |  8 ++---
 pkgs/by-name/as/aspino/package.nix            |  4 +--
 pkgs/by-name/au/autossh/package.nix           |  4 +--
 pkgs/by-name/ba/bakoma_ttf/package.nix        |  4 +--
 pkgs/by-name/ba/basex/package.nix             |  4 +--
 pkgs/by-name/ba/bayescan/package.nix          |  4 +--
 pkgs/by-name/bi/bibclean/package.nix          |  4 +--
 pkgs/by-name/bl/blas-reference/package.nix    |  4 +--
 pkgs/by-name/bl/bluesnarfer/package.nix       |  4 +--
 pkgs/by-name/bp/bpm-tools/package.nix         |  4 +--
 pkgs/by-name/br/brscan4/package.nix           |  4 +--
 pkgs/by-name/br/brscan4/udev_rules_type1.nix  |  4 +--
 pkgs/by-name/bs/bsdbuild/package.nix          |  4 +--
 pkgs/by-name/bs/bsdgames/package.nix          | 24 +++++++-------
 pkgs/by-name/bu/bulletml/package.nix          |  8 ++---
 pkgs/by-name/bu/bupc/package.nix              |  4 +--
 pkgs/by-name/ca/calculix-ccx/package.nix      |  4 +--
 pkgs/by-name/ca/canon-cups-ufr2/package.nix   |  4 +--
 pkgs/by-name/ca/caps/package.nix              |  4 +--
 pkgs/by-name/cd/cddiscid/package.nix          |  4 +--
 pkgs/by-name/cf/cfr/package.nix               |  4 +--
 pkgs/by-name/ch/chntpw/package.nix            |  4 +--
 pkgs/by-name/ci/ciopfs/package.nix            |  4 +--
 pkgs/by-name/cl/cl-launch/package.nix         |  4 +--
 pkgs/by-name/cm/cmt/package.nix               |  4 +--
 pkgs/by-name/cn/cnstrokeorder/package.nix     |  4 +--
 pkgs/by-name/co/collapseos-cvm/package.nix    |  4 +--
 pkgs/by-name/co/corosync/package.nix          |  4 +--
 pkgs/by-name/cp/cpuid/package.nix             |  4 +--
 pkgs/by-name/cr/cryptoverif/package.nix       |  4 +--
 pkgs/by-name/cu/cups-dymo/package.nix         |  4 +--
 .../cu/cups-toshiba-estudio/package.nix       |  4 +--
 pkgs/by-name/cu/cutee/package.nix             |  4 +--
 pkgs/by-name/cv/cvsq/package.nix              |  4 +--
 pkgs/by-name/da/daemon/package.nix            |  4 +--
 pkgs/by-name/dd/dd_rescue/package.nix         |  4 +--
 pkgs/by-name/de/dell-530cdn/package.nix       |  4 +--
 pkgs/by-name/de/detach/package.nix            |  4 +--
 pkgs/by-name/dj/djbdns/package.nix            |  4 +--
 pkgs/by-name/dj/djvu2pdf/package.nix          |  4 +--
 pkgs/by-name/dm/dmd/binary.nix                |  4 +--
 pkgs/by-name/do/docbook2mdoc/package.nix      |  4 +--
 pkgs/by-name/do/docbook5/package.nix          |  4 +--
 pkgs/by-name/du/duktape/package.nix           |  4 +--
 pkgs/by-name/eb/ebtables/package.nix          |  4 +--
 pkgs/by-name/ec/ec2-api-tools/package.nix     |  4 +--
 pkgs/by-name/ec/eclipse-mat/package.nix       |  4 +--
 .../en/endgame-singularity/package.nix        |  4 +--
 pkgs/by-name/er/ergoscf/package.nix           |  4 +--
 pkgs/by-name/ex/exonerate/package.nix         |  4 +--
 pkgs/by-name/fa/fairymax/package.nix          |  8 ++---
 pkgs/by-name/fa/fastjet/package.nix           |  4 +--
 pkgs/by-name/fc/fcrackzip/package.nix         |  4 +--
 pkgs/by-name/fi/fil-plugins/package.nix       |  4 +--
 pkgs/by-name/fl/flexibee/package.nix          |  4 +--
 pkgs/by-name/fl/flpsed/package.nix            |  4 +--
 pkgs/by-name/fo/fondu/package.nix             |  4 +--
 .../by-name/ge/gentium-book-basic/package.nix |  4 +--
 pkgs/by-name/ge/gentium-book/package.nix      |  4 +--
 pkgs/by-name/ge/gentium-plus/package.nix      |  4 +--
 pkgs/by-name/ge/gentium/package.nix           |  4 +--
 pkgs/by-name/ge/getopt/package.nix            |  4 +--
 pkgs/by-name/gf/gfan/package.nix              |  4 +--
 pkgs/by-name/gf/gfie/package.nix              |  4 +--
 pkgs/by-name/gk/gkrellm/package.nix           |  4 +--
 pkgs/by-name/gl/gl2ps/package.nix             |  4 +--
 pkgs/by-name/gl/globulation2/package.nix      |  4 +--
 pkgs/by-name/go/google-chrome/package.nix     |  4 +--
 pkgs/by-name/go/gorilla-bin/package.nix       |  4 +--
 pkgs/by-name/gr/grepcidr/package.nix          |  4 +--
 pkgs/by-name/gy/gyre-fonts/package.nix        |  4 +--
 pkgs/by-name/he/hepmc2/package.nix            |  4 +--
 pkgs/by-name/hp/hpcg/package.nix              |  4 +--
 pkgs/by-name/ic/icecast/package.nix           |  4 +--
 pkgs/by-name/ic/iconnamingutils/package.nix   |  4 +--
 pkgs/by-name/if/ifmetric/package.nix          |  4 +--
 pkgs/by-name/if/iftop/package.nix             |  4 +--
 pkgs/by-name/il/ilbc/package.nix              |  4 +--
 pkgs/by-name/im/iml/package.nix               |  4 +--
 pkgs/by-name/in/inchi/package.nix             |  8 ++---
 pkgs/by-name/io/iozone/package.nix            |  8 ++---
 pkgs/by-name/it/itstool/package.nix           |  4 +--
 pkgs/by-name/it/itsx/package.nix              |  4 +--
 .../by-name/ja/jack_oscrolloscope/package.nix |  4 +--
 pkgs/by-name/jc/jconvolver/package.nix        |  8 ++---
 pkgs/by-name/jd/jdom/package.nix              |  4 +--
 pkgs/by-name/jf/jflex/package.nix             |  4 +--
 pkgs/by-name/jy/jython/package.nix            |  4 +--
 pkgs/by-name/ka/kawkab-mono-font/package.nix  |  4 +--
 pkgs/by-name/ke/keyfuzz/package.nix           |  4 +--
 pkgs/by-name/ki/kingstvis/package.nix         |  4 +--
 pkgs/by-name/ky/kytea/package.nix             |  4 +--
 pkgs/by-name/lc/lcab/package.nix              |  4 +--
 pkgs/by-name/le/lemon/package.nix             |  8 ++---
 pkgs/by-name/li/libaacs/package.nix           |  4 +--
 pkgs/by-name/li/libasyncns/package.nix        |  4 +--
 pkgs/by-name/li/libatasmart/package.nix       |  4 +--
 pkgs/by-name/li/libbdplus/package.nix         |  4 +--
 pkgs/by-name/li/libcanberra/package.nix       |  4 +--
 pkgs/by-name/li/libdaemon/package.nix         |  4 +--
 pkgs/by-name/li/libdvbpsi/package.nix         |  4 +--
 pkgs/by-name/li/libdvdcss/package.nix         |  4 +--
 pkgs/by-name/li/libertine-g/package.nix       |  4 +--
 pkgs/by-name/li/libestr/package.nix           |  4 +--
 pkgs/by-name/li/libev/package.nix             |  4 +--
 .../li/libguestfs-appliance/package.nix       |  4 +--
 pkgs/by-name/li/libjpeg_original/package.nix  |  4 +--
 pkgs/by-name/li/liblangtag/package.nix        |  4 +--
 pkgs/by-name/li/liblogging/package.nix        |  4 +--
 pkgs/by-name/li/liblognorm/package.nix        |  4 +--
 pkgs/by-name/li/liblzf/package.nix            |  4 +--
 pkgs/by-name/li/libogg/package.nix            |  4 +--
 pkgs/by-name/li/libpst/package.nix            |  4 +--
 pkgs/by-name/li/libptytty/package.nix         |  4 +--
 pkgs/by-name/li/libroxml/package.nix          |  4 +--
 pkgs/by-name/li/libtirpc/package.nix          |  4 +--
 pkgs/by-name/li/libutempter/package.nix       |  4 +--
 pkgs/by-name/li/libzmf/package.nix            |  4 +--
 pkgs/by-name/lk/lkproof/package.nix           |  4 +--
 pkgs/by-name/lp/lpcnet/package.nix            |  4 +--
 pkgs/by-name/lr/lrs/package.nix               |  4 +--
 pkgs/by-name/ls/lsscsi/package.nix            |  4 +--
 pkgs/by-name/lt/ltl2ba/package.nix            |  4 +--
 pkgs/by-name/lw/lwm/package.nix               |  4 +--
 pkgs/by-name/ma/macopix/package.nix           |  4 +--
 pkgs/by-name/ma/maelstrom/package.nix         |  4 +--
 pkgs/by-name/mb/mbuffer/package.nix           |  4 +--
 pkgs/by-name/me/memtester/package.nix         |  4 +--
 .../mf/mfcl8690cdwcupswrapper/package.nix     |  4 +--
 pkgs/by-name/mf/mfcl8690cdwlpr/package.nix    |  4 +--
 pkgs/by-name/mi/mimetic/package.nix           |  4 +--
 pkgs/by-name/mo/molotov/package.nix           |  4 +--
 pkgs/by-name/mo/moon-buggy/package.nix        |  4 +--
 pkgs/by-name/ms/msr/package.nix               |  4 +--
 pkgs/by-name/mu/musl/package.nix              |  8 ++---
 pkgs/by-name/mv/mvapich/package.nix           |  4 +--
 pkgs/by-name/my/mystem/package.nix            |  4 +--
 pkgs/by-name/n2/n2048/package.nix             |  4 +--
 pkgs/by-name/na/nafees/package.nix            | 20 ++++++------
 pkgs/by-name/nb/nbench/package.nix            |  4 +--
 pkgs/by-name/nl/nload/package.nix             |  4 +--
 pkgs/by-name/ns/nsf-ordlista/package.nix      |  4 +--
 pkgs/by-name/nt/ntl/package.nix               |  4 +--
 pkgs/by-name/nu/nuttcp/package.nix            |  4 +--
 pkgs/by-name/ol/olympus-unwrapped/package.nix |  4 +--
 pkgs/by-name/op/openbox/package.nix           |  8 ++---
 pkgs/by-name/op/openclonk/package.nix         |  4 +--
 pkgs/by-name/op/opencsg/package.nix           |  4 +--
 pkgs/by-name/op/openfst/package.nix           |  4 +--
 pkgs/by-name/op/opengrm-ngram/package.nix     |  4 +--
 pkgs/by-name/op/opusfile/package.nix          |  4 +--
 pkgs/by-name/ot/otf2/package.nix              |  4 +--
 pkgs/by-name/p0/p0f/package.nix               |  4 +--
 pkgs/by-name/pa/pam_tmpdir/package.nix        |  4 +--
 pkgs/by-name/pa/papi/package.nix              |  4 +--
 pkgs/by-name/pa/pari-galdata/package.nix      |  4 +--
 .../by-name/pa/pari-seadata-small/package.nix |  4 +--
 pkgs/by-name/pa/paup-cli/package.nix          |  4 +--
 pkgs/by-name/pc/pcsc-scm-scl011/package.nix   |  4 +--
 pkgs/by-name/pe/pecita/package.nix            |  4 +--
 pkgs/by-name/pe/perseus/package.nix           |  4 +--
 pkgs/by-name/ph/phrasendrescher/package.nix   |  4 +--
 pkgs/by-name/pi/pinpoint/package.nix          |  4 +--
 pkgs/by-name/po/pod2mdoc/package.nix          |  4 +--
 pkgs/by-name/po/polygraph/package.nix         |  4 +--
 pkgs/by-name/po/popa3d/package.nix            |  4 +--
 pkgs/by-name/re/red/package.nix               |  4 +--
 pkgs/by-name/re/remotebox/package.nix         |  4 +--
 pkgs/by-name/ro/rott/package.nix              |  4 +--
 pkgs/by-name/rr/rrootage/package.nix          |  4 +--
 pkgs/by-name/ru/runit/package.nix             |  4 +--
 pkgs/by-name/sa/safefile/package.nix          |  4 +--
 pkgs/by-name/sa/saleae-logic/package.nix      |  4 +--
 .../package.nix                               |  4 +--
 pkgs/by-name/sc/scheherazade/package.nix      |  4 +--
 pkgs/by-name/sd/SDL2_gfx/package.nix          |  4 +--
 pkgs/by-name/sd/SDL_mixer/package.nix         |  4 +--
 pkgs/by-name/sd/sdparm/package.nix            |  4 +--
 .../se/selenium-server-standalone/package.nix |  4 +--
 pkgs/by-name/se/serviio/package.nix           |  4 +--
 pkgs/by-name/si/siege/package.nix             |  4 +--
 pkgs/by-name/si/sienna/package.nix            |  4 +--
 pkgs/by-name/si/sixpair/package.nix           |  4 +--
 pkgs/by-name/sm/smack/package.nix             |  4 +--
 pkgs/by-name/sn/snipes/package.nix            |  4 +--
 pkgs/by-name/sn/snmpcheck/package.nix         |  4 +--
 pkgs/by-name/sp/sphinxsearch/package.nix      |  4 +--
 pkgs/by-name/sp/spooles/package.nix           |  4 +--
 pkgs/by-name/st/stacks/package.nix            |  4 +--
 pkgs/by-name/st/stone/package.nix             |  4 +--
 pkgs/by-name/sw/swfmill/package.nix           |  4 +--
 pkgs/by-name/sw/swiften/package.nix           |  4 +--
 pkgs/by-name/sy/sysklogd/package.nix          |  4 +--
 pkgs/by-name/te/ted/package.nix               |  4 +--
 pkgs/by-name/te/telepathy-idle/package.nix    |  4 +--
 pkgs/by-name/te/tet/package.nix               |  4 +--
 pkgs/by-name/te/texi2mdoc/package.nix         |  4 +--
 pkgs/by-name/te/textadept/deps.nix            | 16 +++++-----
 pkgs/by-name/ti/tie/package.nix               |  4 +--
 pkgs/by-name/ti/tigerjython/package.nix       |  4 +--
 pkgs/by-name/ti/tinycdb/package.nix           |  4 +--
 pkgs/by-name/ti/titanion/package.nix          |  4 +--
 pkgs/by-name/to/torus-trooper/package.nix     |  4 +--
 pkgs/by-name/tt/ttf-envy-code-r/package.nix   |  4 +--
 pkgs/by-name/tu/tumiki-fighters/package.nix   |  4 +--
 pkgs/by-name/uc/ucs-fonts/package.nix         | 12 +++----
 pkgs/by-name/ud/udig/package.nix              |  8 ++---
 pkgs/by-name/ud/udns/package.nix              |  4 +--
 pkgs/by-name/ui/uif2iso/package.nix           |  4 +--
 pkgs/by-name/un/uni-vga/package.nix           |  4 +--
 pkgs/by-name/ur/urbanterror/package.nix       |  4 +--
 pkgs/by-name/us/usb-modeswitch/data.nix       |  4 +--
 pkgs/by-name/us/usb-modeswitch/package.nix    |  4 +--
 pkgs/by-name/we/weather/package.nix           |  4 +--
 pkgs/by-name/wo/wordnet/package.nix           |  4 +--
 pkgs/by-name/x3/x3270/package.nix             |  4 +--
 pkgs/by-name/xc/xcowsay/package.nix           |  4 +--
 pkgs/by-name/xe/xearth/package.nix            |  4 +--
 pkgs/by-name/xm/xmage/package.nix             |  4 +--
 pkgs/by-name/xx/xxgdb/package.nix             |  4 +--
 pkgs/by-name/ya/yabasic/package.nix           |  4 +--
 pkgs/by-name/ze/zeroad-data/package.nix       |  4 +--
 pkgs/by-name/ze/zeroad-unwrapped/package.nix  |  4 +--
 pkgs/by-name/zi/zita-alsa-pcmi/package.nix    |  4 +--
 pkgs/by-name/zi/zita-convolver/package.nix    |  4 +--
 pkgs/by-name/zt/ztools/package.nix            |  4 +--
 pkgs/data/icons/tango-icon-theme/default.nix  |  4 +--
 pkgs/desktops/enlightenment/rage/default.nix  |  4 +--
 .../compilers/ocaml/ber-metaocaml.nix         |  4 +--
 .../development/compilers/smlnj/bootstrap.nix |  4 +--
 pkgs/development/libraries/celt/0.5.1.nix     |  4 +--
 pkgs/development/libraries/celt/0.7.nix       |  4 +--
 pkgs/development/libraries/celt/default.nix   |  4 +--
 .../libraries/java/rhino/default.nix          |  4 +--
 .../development/libraries/libagar/default.nix |  4 +--
 .../libraries/libdvdnav/default.nix           |  4 +--
 .../libraries/libdvdread/default.nix          |  4 +--
 pkgs/development/libraries/libunique/3.x.nix  |  4 +--
 .../libraries/physics/hepmc3/default.nix      |  4 +--
 pkgs/development/libraries/speex/default.nix  |  4 +--
 pkgs/development/lisp-modules/asdf/2.26.nix   |  4 +--
 pkgs/development/lisp-modules/asdf/3.1.nix    |  4 +--
 pkgs/development/lisp-modules/asdf/3.3.nix    |  4 +--
 .../development/lisp-modules/asdf/default.nix |  4 +--
 .../lua-modules/generated-packages.nix        | 12 +++----
 pkgs/development/lua-modules/overrides.nix    |  4 +--
 .../ocaml-modules/cryptgps/default.nix        |  4 +--
 .../ocaml-modules/elina/default.nix           |  4 +--
 .../ocaml-modules/hmap/default.nix            |  4 +--
 .../ocaml-modules/lutils/default.nix          |  4 +--
 .../ocaml-modules/ocamlnat/default.nix        |  4 +--
 .../ocaml-modules/ocamlnet/default.nix        |  4 +--
 .../ocaml-modules/rdbg/default.nix            |  4 +--
 .../python-modules/omniorbpy/default.nix      |  4 +--
 .../python-modules/python-efl/default.nix     |  4 +--
 .../tcl-modules/by-name/td/tdom/package.nix   |  4 +--
 pkgs/games/duckmarines/default.nix            |  4 +--
 pkgs/games/liquidwar/5.nix                    |  4 +--
 pkgs/games/mrrescue/default.nix               |  4 +--
 pkgs/games/sgt-puzzles/default.nix            |  4 +--
 pkgs/games/warsow/default.nix                 |  4 +--
 pkgs/misc/lilypond/default.nix                |  4 +--
 pkgs/os-specific/linux/ffado/default.nix      |  4 +--
 pkgs/servers/asterisk/default.nix             |  4 +--
 pkgs/servers/pulseaudio/default.nix           |  4 +--
 pkgs/test/texlive/default.nix                 |  4 +--
 pkgs/tools/archivers/zpaq/zpaqd.nix           |  4 +--
 .../fcitx5/fcitx5-chinese-addons.nix          |  8 ++---
 pkgs/tools/typesetting/tex/tetex/default.nix  |  8 ++---
 308 files changed, 690 insertions(+), 690 deletions(-)

diff --git a/pkgs/applications/audio/chuck/default.nix b/pkgs/applications/audio/chuck/default.nix
index aa640b573ddd..9a94c565c579 100644
--- a/pkgs/applications/audio/chuck/default.nix
+++ b/pkgs/applications/audio/chuck/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   pname = "chuck";
 
   src = fetchurl {
-    url = "http://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
-    sha256 = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
+    url = "https://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs =
diff --git a/pkgs/applications/audio/vorbis-tools/default.nix b/pkgs/applications/audio/vorbis-tools/default.nix
index 2632fafb6751..433cc69c687e 100644
--- a/pkgs/applications/audio/vorbis-tools/default.nix
+++ b/pkgs/applications/audio/vorbis-tools/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "1.4.3";
 
   src = fetchurl {
-    url = "http://downloads.xiph.org/releases/vorbis/vorbis-tools-${version}.tar.gz";
-    hash = "sha256-of493Gd3vc6/a3l+ft/gQ3lUskdW/8yMa4FrY+BGDd4=";
+    url = "https://downloads.xiph.org/releases/vorbis/vorbis-tools-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
index 10388a6d822d..424d9bdfe3fd 100644
--- a/pkgs/applications/editors/texmaker/default.nix
+++ b/pkgs/applications/editors/texmaker/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "6.0.1";
 
   src = fetchurl {
-    url = "http://www.xm1math.net/texmaker/texmaker-${version}.tar.bz2";
-    hash = "sha256-uMI13wzY/XcUzXDTte42MWOwJUqd6pGAeBuPDi5GyvY=";
+    url = "https://www.xm1math.net/texmaker/texmaker-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
index e74e02d9e506..e9f72ba4c788 100644
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ b/pkgs/applications/emulators/kega-fusion/default.nix
@@ -39,13 +39,13 @@ stdenv.mkDerivation {
   version = "3.63x";
 
   src = fetchurl {
-    url = "http://www.carpeludum.com/download/Fusion363x.tar.gz";
-    sha256 = "14s6czy20h5khyy7q95hd7k77v17ssafv9l6lafkiysvj2nmw94g";
+    url = "https://www.carpeludum.com/download/Fusion363x.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   plugins = fetchurl {
-    url = "http://www.carpeludum.com/download/PluginsLinux.tar.gz";
-    sha256 = "0d623cvh6n5ijj3wb64g93mxx2xbichsn7hj7brbb0ndw5cs70qj";
+    url = "https://www.carpeludum.com/download/PluginsLinux.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   runner = writeText "kega-fusion" ''
diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
index a80f3061241c..825189e84176 100644
--- a/pkgs/applications/misc/ding/default.nix
+++ b/pkgs/applications/misc/ding/default.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   version = "1.9";
 
   src = fetchurl {
-    url = "http://ftp.tu-chemnitz.de/pub/Local/urz/ding/ding-${version}.tar.gz";
-    sha256 = "sha256-aabIH894WihsBTo1LzIBzIZxxyhRYVxLcHpDQwmwmOU=";
+    url = "https://ftp.tu-chemnitz.de/pub/Local/urz/ding/ding-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/applications/misc/mkgmap/deps.nix b/pkgs/applications/misc/mkgmap/deps.nix
index 68cd5a79fe72..78b5a2a88bcf 100644
--- a/pkgs/applications/misc/mkgmap/deps.nix
+++ b/pkgs/applications/misc/mkgmap/deps.nix
@@ -1,12 +1,12 @@
 { fetchurl }:
 {
   fastutil = fetchurl {
-    url = "http://ivy.mkgmap.org.uk/repo/it.unimi.dsi/fastutil/6.5.15-mkg.1b/jars/fastutil.jar";
-    sha256 = "0d88m0rpi69wgxhnj5zh924q4zsvxq8m4ybk7m9mr3gz1hx0yx8c";
+    url = "https://ivy.mkgmap.org.uk/repo/it.unimi.dsi/fastutil/6.5.15-mkg.1b/jars/fastutil.jar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   osmpbf = fetchurl {
-    url = "http://ivy.mkgmap.org.uk/repo/crosby/osmpbf/1.3.3/jars/osmpbf.jar";
-    sha256 = "0zb4pqkwly5z30ww66qhhasdhdrzwmrw00347yrbgyk2ii4wjad3";
+    url = "https://ivy.mkgmap.org.uk/repo/crosby/osmpbf/1.3.3/jars/osmpbf.jar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   protobuf = fetchurl {
     url = "mirror://maven/com/google/protobuf/protobuf-java/2.5.0/protobuf-java-2.5.0.jar";
diff --git a/pkgs/applications/networking/browsers/netsurf/browser.nix b/pkgs/applications/networking/browsers/netsurf/browser.nix
index 6396009fd47a..8fc40c05b3ab 100644
--- a/pkgs/applications/networking/browsers/netsurf/browser.nix
+++ b/pkgs/applications/networking/browsers/netsurf/browser.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.11";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/netsurf/releases/source/netsurf-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-wopiau/uQo0FOxP4i1xECSIkWXZSLRLq8TfP0y0gHLI=";
+    url = "https://download.netsurf-browser.org/netsurf/releases/source/netsurf-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/browsers/netsurf/buildsystem.nix b/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
index aae1857ba079..909fd827f794 100644
--- a/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
+++ b/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.10";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/buildsystem-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PT451WnkRnfEsXkSm95hTGV5jis+YlMWAjnR/W6uTXk=";
+    url = "https://download.netsurf-browser.org/libs/releases/buildsystem-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   makeFlags = [
diff --git a/pkgs/applications/networking/browsers/netsurf/libcss.nix b/pkgs/applications/networking/browsers/netsurf/libcss.nix
index df87bdfea90d..c352ae647683 100644
--- a/pkgs/applications/networking/browsers/netsurf/libcss.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libcss.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.9.2";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libcss-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-LfIVu+w01R1gwaBLAbLfTV0Y9RDx86evS4DN21ZxFU4=";
+    url = "https://download.netsurf-browser.org/libs/releases/libcss-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/browsers/netsurf/libdom.nix b/pkgs/applications/networking/browsers/netsurf/libdom.nix
index 43ac93f7c9db..9ed70608571e 100644
--- a/pkgs/applications/networking/browsers/netsurf/libdom.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libdom.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.2";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libdom-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-0F5FrxZUcBTCsKOuzzZw+hPUGfUFs/X8esihSR/DDzw=";
+    url = "https://download.netsurf-browser.org/libs/releases/libdom-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/browsers/netsurf/libhubbub.nix b/pkgs/applications/networking/browsers/netsurf/libhubbub.nix
index 85a086702a4d..225ab341f0b0 100644
--- a/pkgs/applications/networking/browsers/netsurf/libhubbub.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libhubbub.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3.8";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libhubbub-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-isHm9fPUjAUUHVk5FxlTQpDFnNAp78JJ60/brBAs1aU=";
+    url = "https://download.netsurf-browser.org/libs/releases/libhubbub-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix b/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
index 59c37ef3869e..de09d7e9e832 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.7";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsbmp-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VAenaCoSK6qqWhW1BSkOLTffVME8Xt70sJ0SyGLYIpM=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnsbmp-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsfb.nix b/pkgs/applications/networking/browsers/netsurf/libnsfb.nix
index 7faf219e855b..e43f675216ca 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnsfb.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnsfb.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.2.2";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsfb-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-vkRso+tU35A/LamDEdEH11dM0R9awHE+YZFW1NGeo5o=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnsfb-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsgif.nix b/pkgs/applications/networking/browsers/netsurf/libnsgif.nix
index 1a4b2dcaebb7..1717c5ac90a6 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnsgif.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnsgif.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.0";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsgif-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-YBTIQvYUVNL1oPgkPXqNe96bfaPM/cotNGx8CyxMBhs=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnsgif-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libnslog.nix b/pkgs/applications/networking/browsers/netsurf/libnslog.nix
index c7cff75ecd06..8bae46cb4f2f 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnslog.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnslog.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.3";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnslog-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-/JjcqdfvpnCWRwpdlsAjFG4lv97AjA23RmHHtNsEU9A=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnslog-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/browsers/netsurf/libnspsl.nix b/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
index 3b07876961fa..d2ee9185ecf2 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.6";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnspsl-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-08WCBct40xC/gcpVNHotCYcZzsrHBGvDZ5g7E4tFAgs=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnspsl-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsutils.nix b/pkgs/applications/networking/browsers/netsurf/libnsutils.nix
index d72cbc6eec27..9d16b7d106cd 100644
--- a/pkgs/applications/networking/browsers/netsurf/libnsutils.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libnsutils.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.1";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VpS0Um5FjtAAQTzmAnWJy+EKJXp+zwZaAUIdxymd6pI=";
+    url = "https://download.netsurf-browser.org/libs/releases/libnsutils-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix b/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
index 55bc05cbbf11..d9b50f7d6934 100644
--- a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.2.5";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libparserutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-MX7VxxjxeSe1chl0uuXeMsP9bQVdsTGtMbQxKgMu0Tk=";
+    url = "https://download.netsurf-browser.org/libs/releases/libparserutils-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs =
diff --git a/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix b/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
index 7afe97c3bf9a..e393e46c07f1 100644
--- a/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.8";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libsvgtiny-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-w1cifwLoP7KnaxK5ARkaCCIp2x8Ac2Lo8xx1RRDCoBw=";
+    url = "https://download.netsurf-browser.org/libs/releases/libsvgtiny-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix b/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
index 9740911160f3..13ae3381ffd7 100644
--- a/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.4.0-1";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libutf8proc-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-AasdaYnBx3VQkNskw/ZOSflcVgrknCa+xRQrrGgCxHI=";
+    url = "https://download.netsurf-browser.org/libs/releases/libutf8proc-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/browsers/netsurf/libwapcaplet.nix b/pkgs/applications/networking/browsers/netsurf/libwapcaplet.nix
index 6f783a35f7ee..33acbda741fb 100644
--- a/pkgs/applications/networking/browsers/netsurf/libwapcaplet.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libwapcaplet.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.3";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libwapcaplet-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-myqh3W1mRfjpkrNpf9vYfwwOHaVyH6VO0ptITRMWDFw=";
+    url = "https://download.netsurf-browser.org/libs/releases/libwapcaplet-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ buildsystem ];
diff --git a/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix b/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
index efd68a30571f..113451271154 100644
--- a/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
+++ b/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.8";
 
   src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-TY1TrQAK2nEncjZeanPrj8XOl1hK+chlrFsmohh/HLM=";
+    url = "https://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix b/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix
index 5ac38f7db782..73f486dbae71 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
     inherit version;
   };
   src = fetchurl {
-    url = "http://www.muchsync.org/src/${pname}-${version}.tar.gz";
-    hash = "sha256-+D4vb80O9IE0df3cjTkoVoZlTaX0FWWh6ams14Gjvqw=";
+    url = "https://www.muchsync.org/src/${pname}-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
index d67e875f5bd6..9e25a4770477 100644
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ b/pkgs/applications/radio/wsjtx/default.nix
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
   version = "2.7.0";
 
   src = fetchgit {
-    url = "http://git.code.sf.net/p/wsjt/wsjtx";
+    url = "https://git.code.sf.net/p/wsjt/wsjtx";
     rev = "wsjtx-${version}";
-    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
index dc1822bfa59d..d7fe62aadae1 100644
--- a/pkgs/applications/science/chemistry/marvin/default.nix
+++ b/pkgs/applications/science/chemistry/marvin/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "marvin-${version}.deb";
-    url = "http://dl.chemaxon.com/marvin/${version}/marvin_linux_${lib.versions.majorMinor version}.deb";
-    hash = "sha256-zE/9EaOsNJwzE4Doasm9N8QG4t7wDOxqpV/Nhc4p7Ws=";
+    url = "https://dl.chemaxon.com/marvin/${version}/marvin_linux_${lib.versions.majorMinor version}.deb";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/science/electronics/bitscope/packages.nix b/pkgs/applications/science/electronics/bitscope/packages.nix
index 94ab661ee8b9..3e2e24d8e8cb 100644
--- a/pkgs/applications/science/electronics/bitscope/packages.nix
+++ b/pkgs/applications/science/electronics/bitscope/packages.nix
@@ -21,8 +21,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "08mc82pjamyyyhh15sagsv0sc7yx5v5n54bg60fpj7v41wdwrzxw";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -40,8 +40,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "00b4gxwz7w6pmfrcz14326b24kl44hp0gzzqcqxwi5vws3f0y49d";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -59,8 +59,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "05xr5mnka1v3ibcasg74kmj6nlv1nmn3lca1wv77whkq85cmz0s1";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -78,8 +78,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0fc6crfkprj78dxxhvhbn1dx1db5chm0cpwlqpqv8sz6whp12mcj";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -97,8 +97,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0lkb7z9gfkiyxdwh4dq1zxfls8gzdw0na1vrrbgnxfg3klv4xns3";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -116,8 +116,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0nirbci6ymhk4h4bck2s4wbsl5r9yndk2jvvv72zwkg21248mnbp";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -138,8 +138,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "1ybjfbh3narn29ll4nci4b7rnxy0hj3wdfm4v8c6pjr8pfvv9spy";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 
@@ -157,8 +157,8 @@ in
       };
 
       src = fetchurl {
-        url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "1079n7msq6ks0n4aasx40rd4q99w8j9hcsaci71nd2im2jvjpw9a";
+        url = "https://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
     };
 }
diff --git a/pkgs/applications/science/geometry/tetgen/default.nix b/pkgs/applications/science/geometry/tetgen/default.nix
index 56b6bcbe9297..a515d83b41bf 100644
--- a/pkgs/applications/science/geometry/tetgen/default.nix
+++ b/pkgs/applications/science/geometry/tetgen/default.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.6.0";
 
   src = fetchurl {
-    url = "http://wias-berlin.de/software/tetgen/1.5/src/tetgen${version}.tar.gz";
-    sha256 = "sha256-h7XmHr06Rx/E8s3XEkwrEd1mOfT+sflBpdL1EQ0Fzjk=";
+    url = "https://wias-berlin.de/software/tetgen/1.5/src/tetgen${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
index 62da3a42e067..e000e681af60 100644
--- a/pkgs/applications/science/logic/abella/default.nix
+++ b/pkgs/applications/science/logic/abella/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.0.8";
 
   src = fetchurl {
-    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
+    url = "https://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
index 695ff369d96c..2fcc1cd8eebc 100644
--- a/pkgs/applications/science/logic/klee/klee-uclibc.nix
+++ b/pkgs/applications/science/logic/klee/klee-uclibc.nix
@@ -16,8 +16,8 @@
 let
   localeSrcBase = "uClibc-locale-030818.tgz";
   localeSrc = fetchurl {
-    url = "http://www.uclibc.org/downloads/${localeSrcBase}";
-    sha256 = "xDYr4xijjxjZjcz0YtItlbq5LwVUi7k/ZSmP6a+uvVc=";
+    url = "https://www.uclibc.org/downloads/${localeSrcBase}";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   resolvedExtraKleeuClibcConfig = lib.mapAttrsToList (name: value: "${name}=${value}") (
     extraKleeuClibcConfig
diff --git a/pkgs/applications/science/logic/spass/default.nix b/pkgs/applications/science/logic/spass/default.nix
index fff6a6b0858b..ad57e055ffe5 100644
--- a/pkgs/applications/science/logic/spass/default.nix
+++ b/pkgs/applications/science/logic/spass/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation {
   version = "${baseVersion}.${minorVersion}";
 
   src = fetchurl {
-    url = "http://www.spass-prover.org/download/sources/spass${baseVersion}${minorVersion}.tgz";
-    sha256 = "11cyn3kcff4r79rsw2s0xm6rdb8bi0kpkazv2b48jhcms7xw75qp";
+    url = "https://www.spass-prover.org/download/sources/spass${baseVersion}${minorVersion}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/applications/science/logic/statverif/default.nix b/pkgs/applications/science/logic/statverif/default.nix
index 6e6090ffaa14..57203d43c212 100644
--- a/pkgs/applications/science/logic/statverif/default.nix
+++ b/pkgs/applications/science/logic/statverif/default.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.86pl4";
 
   src = fetchurl {
-    url = "http://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${version}.tar.gz";
-    sha256 = "163vdcixs764jj8xa08w80qm4kcijf7xj911yp8jvz6pi1q5g13i";
+    url = "https://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   pf-patch = fetchurl {
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index ee3b038e7970..d9ee395c00cf 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -60,8 +60,8 @@ stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "http://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${version}.tar.bz2";
-    sha256 = "qqE/y8FJ/g8/OR+TMnlYD3Spb9MS1u0GuP8DwtRmcug=";
+    url = "https://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index 782c80599bed..69ea74c5d9ba 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "1.4.3";
 
   src = fetchurl {
-    url = "http://www.6809.org.uk/evilwm/evilwm-${version}.tar.gz";
-    sha256 = "sha256-1ZRbILEskdskEvrA29o/ucPsjeu44bEJg4mSsrG75dQ=";
+    url = "https://www.6809.org.uk/evilwm/evilwm-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/_9/_915resolution/package.nix b/pkgs/by-name/_9/_915resolution/package.nix
index 681855bb2862..02bce65cdc65 100644
--- a/pkgs/by-name/_9/_915resolution/package.nix
+++ b/pkgs/by-name/_9/_915resolution/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.5.3";
 
   src = fetchurl {
-    url = "http://915resolution.mango-lang.org/915resolution-${version}.tar.gz";
-    sha256 = "0hmmy4kkz3x6yigz6hk99416ybznd67dpjaxap50nhay9f1snk5n";
+    url = "https://915resolution.mango-lang.org/915resolution-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patchPhase = "rm *.o";
diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index 0fa2cf78c9f8..590825ed91a0 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4";
 
   src = fetchurl {
-    url = "http://www.delorie.com/store/ace/ace-${finalAttrs.version}.tar.gz";
-    hash = "sha256-H+47BTOSGkKHPAYj8z2HOgZ7HuxY8scMAUSRRueaTM4=";
+    url = "https://www.delorie.com/store/ace/ace-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ac/actkbd/package.nix b/pkgs/by-name/ac/actkbd/package.nix
index bd838c13f50a..f58169177dd0 100644
--- a/pkgs/by-name/ac/actkbd/package.nix
+++ b/pkgs/by-name/ac/actkbd/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.2.8";
 
   src = fetchurl {
-    url = "http://users.softlab.ece.ntua.gr/~thkala/projects/actkbd/files/actkbd-${version}.tar.bz2";
-    sha256 = "1ipb7k5q7k7p54is96ij2n74jfa6xc0llb9lpjwxhsqviqxn9slm";
+    url = "https://users.softlab.ece.ntua.gr/~thkala/projects/actkbd/files/actkbd-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/al/alchemy/package.nix b/pkgs/by-name/al/alchemy/package.nix
index 658afb3da34f..8f0ea6dbc870 100644
--- a/pkgs/by-name/al/alchemy/package.nix
+++ b/pkgs/by-name/al/alchemy/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   src = fetchurl {
-    url = "http://al.chemy.org/files/Alchemy-${version}.tar.gz";
-    sha256 = "0449bvdccgx1jqnws1bckzs4nv2d230523qs0jx015gi81s1q7li";
+    url = "https://al.chemy.org/files/Alchemy-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/am/AMB-plugins/package.nix b/pkgs/by-name/am/AMB-plugins/package.nix
index 3dc01d0b2f4e..76ad9aa292f0 100644
--- a/pkgs/by-name/am/AMB-plugins/package.nix
+++ b/pkgs/by-name/am/AMB-plugins/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "AMB-plugins";
   version = "0.8.1";
   src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "0x4blm4visjqj0ndqr0cg776v3b7lvplpc8cgi9n51llhavn0jpl";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ ladspaH ];
diff --git a/pkgs/by-name/ar/argus-clients/package.nix b/pkgs/by-name/ar/argus-clients/package.nix
index 11e5235bc1c8..f6d753ddc2d9 100644
--- a/pkgs/by-name/ar/argus-clients/package.nix
+++ b/pkgs/by-name/ar/argus-clients/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "3.0.8.3";
 
   src = fetchurl {
-    url = "http://qosient.com/argus/src/${pname}-${version}.tar.gz";
-    sha256 = "sha256-uNTvi6zbrYHAivQMPkhlNCoqRW9GOkgKvCf3mInds80=";
+    url = "https://qosient.com/argus/src/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
diff --git a/pkgs/by-name/ar/arj/package.nix b/pkgs/by-name/ar/arj/package.nix
index e094a87cd245..a80674d1e06d 100644
--- a/pkgs/by-name/ar/arj/package.nix
+++ b/pkgs/by-name/ar/arj/package.nix
@@ -12,13 +12,13 @@ gccStdenv.mkDerivation (finalAttrs: {
   debianrev = "28";
 
   src = fetchurl {
-    url = "http://deb.debian.org/debian/pool/main/a/arj/arj_${finalAttrs.version}.orig.tar.gz";
-    hash = "sha256-WJ5Mm8zIZp57bY1vzWTgH2osIf4QqtVqgzBOzDuWp9s=";
+    url = "https://deb.debian.org/debian/pool/main/a/arj/arj_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   versionPatch = fetchzip {
-    url = "http://deb.debian.org/debian/pool/main/a/arj/arj_${finalAttrs.version}-${finalAttrs.debianrev}.debian.tar.xz";
-    hash = "sha256-rmu5RSZ6OHGT093PShzkvC3ktm/U6smta6pmn9D7Jfw=";
+    url = "https://deb.debian.org/debian/pool/main/a/arj/arj_${finalAttrs.version}-${finalAttrs.debianrev}.debian.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/as/aspino/package.nix b/pkgs/by-name/as/aspino/package.nix
index 705964d25c60..f3bf60b6645b 100644
--- a/pkgs/by-name/as/aspino/package.nix
+++ b/pkgs/by-name/as/aspino/package.nix
@@ -9,8 +9,8 @@
 
 let
   glucose' = fetchurl {
-    url = "http://www.labri.fr/perso/lsimon/downloads/softwares/glucose-syrup.tgz";
-    sha256 = "0bq5l2jabhdfhng002qfk0mcj4pfi1v5853x3c7igwfrgx0jmfld";
+    url = "https://www.labri.fr/perso/lsimon/downloads/softwares/glucose-syrup.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 
diff --git a/pkgs/by-name/au/autossh/package.nix b/pkgs/by-name/au/autossh/package.nix
index a533e428dd0c..11212414c176 100644
--- a/pkgs/by-name/au/autossh/package.nix
+++ b/pkgs/by-name/au/autossh/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.4g";
 
   src = fetchurl {
-    url = "http://www.harding.motd.ca/autossh/${pname}-${version}.tgz";
-    sha256 = "0xqjw8df68f4kzkns5gcah61s5wk0m44qdk2z1d6388w6viwxhsz";
+    url = "https://www.harding.motd.ca/autossh/${pname}-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
index f941343fb170..937cccfdd2c2 100644
--- a/pkgs/by-name/ba/bakoma_ttf/package.nix
+++ b/pkgs/by-name/ba/bakoma_ttf/package.nix
@@ -6,8 +6,8 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchurl {
     name = "${pname}.tar.bz2";
-    url = "http://tarballs.nixos.org/sha256/1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km";
-    hash = "sha256-dYaUMneFn1yC5lIMSLQSNmFRW16AdUXGqWBobzAbPsg=";
+    url = "https://tarballs.nixos.org/sha256/1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ba/basex/package.nix b/pkgs/by-name/ba/basex/package.nix
index 44a3fc81bfd0..841332230d1e 100644
--- a/pkgs/by-name/ba/basex/package.nix
+++ b/pkgs/by-name/ba/basex/package.nix
@@ -14,10 +14,10 @@ stdenv.mkDerivation rec {
   version = "12.0";
 
   src = fetchurl {
-    url = "http://files.basex.org/releases/${version}/BaseX${
+    url = "https://files.basex.org/releases/${version}/BaseX${
       builtins.replaceStrings [ "." ] [ "" ] version
     }.zip";
-    hash = "sha256-/9TeaAp2jckG77F8+J3aSpkoXWyTFXvXxnxXgpn58Zc=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ba/bayescan/package.nix b/pkgs/by-name/ba/bayescan/package.nix
index 7fc5e767c470..b7c2061ada7a 100644
--- a/pkgs/by-name/ba/bayescan/package.nix
+++ b/pkgs/by-name/ba/bayescan/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "2.1";
 
   src = fetchurl {
-    url = "http://cmpg.unibe.ch/software/BayeScan/files/BayeScan${version}.zip";
-    sha256 = "0ismima8j8z0zj9yc267rpf7z90w57b2pbqzjnayhc3ab8mcbfy6";
+    url = "https://cmpg.unibe.ch/software/BayeScan/files/BayeScan${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/bi/bibclean/package.nix b/pkgs/by-name/bi/bibclean/package.nix
index a87569b0213e..481d83cbb9f6 100644
--- a/pkgs/by-name/bi/bibclean/package.nix
+++ b/pkgs/by-name/bi/bibclean/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "3.07";
 
   src = fetchurl {
-    url = "http://ftp.math.utah.edu/pub/bibclean/bibclean-${version}.tar.xz";
-    sha256 = "sha256-kZM2eC6ePCBOYPVkhf0fjdZ562IvyP0fSDNZXuEBkaY=";
+    url = "https://ftp.math.utah.edu/pub/bibclean/bibclean-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/bl/blas-reference/package.nix b/pkgs/by-name/bl/blas-reference/package.nix
index 155e23add196..f01a4e6986b4 100644
--- a/pkgs/by-name/bl/blas-reference/package.nix
+++ b/pkgs/by-name/bl/blas-reference/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "3.12.0";
 
   src = fetchurl {
-    url = "http://www.netlib.org/blas/${pname}-${version}.tgz";
-    sha256 = "sha256-zMQbXQiOUNsAMDF66bDJrzdXEME5KsrR/iCWAtpaWq0=";
+    url = "https://www.netlib.org/blas/${pname}-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   passthru = { inherit blas64; };
diff --git a/pkgs/by-name/bl/bluesnarfer/package.nix b/pkgs/by-name/bl/bluesnarfer/package.nix
index a611ab95453b..1807570a40e3 100644
--- a/pkgs/by-name/bl/bluesnarfer/package.nix
+++ b/pkgs/by-name/bl/bluesnarfer/package.nix
@@ -10,9 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1";
 
   src = fetchzip {
-    url = "http://www.alighieri.org/tools/bluesnarfer.tar.gz";
+    url = "https://www.alighieri.org/tools/bluesnarfer.tar.gz";
     stripRoot = false;
-    hash = "sha256-HGdrJZohKIsOkLETBdHz80w6vxmG25aMEWXrQlpMgRw=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = finalAttrs.src.name + "/bluesnarfer";
diff --git a/pkgs/by-name/bp/bpm-tools/package.nix b/pkgs/by-name/bp/bpm-tools/package.nix
index b3d7d8f7aceb..3813fa69a621 100644
--- a/pkgs/by-name/bp/bpm-tools/package.nix
+++ b/pkgs/by-name/bp/bpm-tools/package.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3";
 
   src = fetchurl {
-    url = "http://www.pogo.org.uk/~mark/bpm-tools/releases/bpm-tools-${finalAttrs.version}.tar.gz";
-    sha256 = "151vfbs8h3cibs7kbdps5pqrsxhpjv16y2iyfqbxzsclylgfivrp";
+    url = "https://www.pogo.org.uk/~mark/bpm-tools/releases/bpm-tools-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..6312fae99436 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
   src =
     {
       "i686-linux" = fetchurl {
-        url = "http://download.brother.com/welcome/dlf006646/${pname}-${version}.i386.deb";
-        sha256 = "sha256-ymIAg+rfSYP5uzsAM1hUYZacJ0PXmKEoljNtb0pgGMw=";
+        url = "https://download.brother.com/welcome/dlf006646/${pname}-${version}.i386.deb";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://download.brother.com/welcome/dlf006645/${pname}-${version}.amd64.deb";
diff --git a/pkgs/by-name/br/brscan4/udev_rules_type1.nix b/pkgs/by-name/br/brscan4/udev_rules_type1.nix
index 87ab8be689e7..6f7f298859a7 100644
--- a/pkgs/by-name/br/brscan4/udev_rules_type1.nix
+++ b/pkgs/by-name/br/brscan4/udev_rules_type1.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.0.0-1";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf006654/brother-udev-rule-type1-${version}.all.deb";
-    sha256 = "0i0x5jw135pli4jl9mgnr5n2rrdvml57nw84yq2999r4frza53xi";
+    url = "https://download.brother.com/welcome/dlf006654/brother-udev-rule-type1-${version}.all.deb";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   dontBuild = true;
diff --git a/pkgs/by-name/bs/bsdbuild/package.nix b/pkgs/by-name/bs/bsdbuild/package.nix
index 067d7ebbc8ad..14768e642332 100644
--- a/pkgs/by-name/bs/bsdbuild/package.nix
+++ b/pkgs/by-name/bs/bsdbuild/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "3.1";
 
   src = fetchurl {
-    url = "http://stable.hypertriton.com/bsdbuild/${pname}-${version}.tar.gz";
-    sha256 = "1zrdjh7a6z4khhfw9zrp490afq306cpl5v8wqz2z55ys7k1n5ifl";
+    url = "https://stable.hypertriton.com/bsdbuild/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
index 9fca2faa5ffd..a74211de2d45 100644
--- a/pkgs/by-name/bs/bsdgames/package.nix
+++ b/pkgs/by-name/bs/bsdgames/package.nix
@@ -31,28 +31,28 @@ stdenv.mkDerivation (finalAttrs: {
     # Follow All patches from http://t2sde.org/packages/bsd-games.html
     # May be removed in the next version
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/delay_output-sym.patch";
-      hash = "sha256-qbtp2cJVmEuxbTgpXM2gRHSNLE25OCmNxK+aeBBPRBw=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/delay_output-sym.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/dm-noutmpx.patch";
-      hash = "sha256-oioJ5M7DAUVzX8k998p2h/APn8azw9Z8txmBuly2ouw=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/dm-noutmpx.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix-gcc43.patch";
-      hash = "sha256-9pkJmEOmM5vd/5nm3AlsbJNX0oX1kCtFrmciGpStvlA=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix-gcc43.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix-glibc.patch";
-      hash = "sha256-yNL88XORTXl2qSYTlYCYDN2G++TzBxywBpYdK+ufwrA=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix-glibc.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix.patch";
-      hash = "sha256-UFXvtfVzJLRWvzbv0gaoVdt0vZOUj4UWWqoCZL/BDqE=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/hotfix.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchpatch {
-      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/postfix-bsd.patch";
-      hash = "sha256-Noqq+FpSJb3heejGGHyLYYkHB3fC4qCv/p1XMfEGdx8=";
+      url = "https://svn.exactcode.de/t2/trunk/package/games/bsd-games/postfix-bsd.patch";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
   ];
 
diff --git a/pkgs/by-name/bu/bulletml/package.nix b/pkgs/by-name/bu/bulletml/package.nix
index 344afc966811..7b140c9f5b6c 100644
--- a/pkgs/by-name/bu/bulletml/package.nix
+++ b/pkgs/by-name/bu/bulletml/package.nix
@@ -19,13 +19,13 @@ let
     };
 
   lib_src = fetchurl {
-    url = "http://shinh.skr.jp/libbulletml/libbulletml-${version}.tar.bz2";
-    sha256 = "0yda0zgj2ydgkmby5676f5iiawabxadzh5p7bmy42998sp9g6dvw";
+    url = "https://shinh.skr.jp/libbulletml/libbulletml-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   cpp_src = fetchurl {
-    url = "http://shinh.skr.jp/d/d_cpp.tar.bz2";
-    sha256 = "1ly9qmbb8q9nyadmdap1gmxs3vkniqgchlv2hw7riansz4gg1agh";
+    url = "https://shinh.skr.jp/d/d_cpp.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 
diff --git a/pkgs/by-name/bu/bupc/package.nix b/pkgs/by-name/bu/bupc/package.nix
index b193adbeba11..690ab0bb67dc 100644
--- a/pkgs/by-name/bu/bupc/package.nix
+++ b/pkgs/by-name/bu/bupc/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "2020.12.0";
 
   src = fetchurl {
-    url = "http://upc.lbl.gov/download/release/berkeley_upc-${version}.tar.gz";
-    hash = "sha256-JdpFORlXHpCQE+TivoQQnjQlxQN7C8BNfHvTOSwXbYQ=";
+    url = "https://upc.lbl.gov/download/release/berkeley_upc-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/ca/calculix-ccx/package.nix b/pkgs/by-name/ca/calculix-ccx/package.nix
index 4d59d0d99524..efc29d173e03 100644
--- a/pkgs/by-name/ca/calculix-ccx/package.nix
+++ b/pkgs/by-name/ca/calculix-ccx/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "2.22";
 
   src = fetchurl {
-    url = "http://www.dhondt.de/ccx_${version}.src.tar.bz2";
-    hash = "sha256-OpTcx3WjH1cCKXNLNB1rBjAevcdZhj35Aci5vxhUwLw=";
+    url = "https://www.dhondt.de/ccx_${version}.src.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ gfortran ];
diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index f556ff2b7346..653ce1dc380d 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -45,8 +45,8 @@ let
 
   versionNoDots = builtins.replaceStrings [ "." ] [ "" ] version;
   src_canon = fetchurl {
-    url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-${suffix1}-${suffix2}.tar.gz";
-    hash = "sha256-JQAe/avYG+9TAsH26UGai6u8/upRXwZrGBc/hd4jZe8=";
+    url = "https://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-${suffix1}-${suffix2}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ca/caps/package.nix b/pkgs/by-name/ca/caps/package.nix
index 1e37af40dbac..41c285edd6ab 100644
--- a/pkgs/by-name/ca/caps/package.nix
+++ b/pkgs/by-name/ca/caps/package.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   pname = "caps";
   version = "0.9.26";
   src = fetchurl {
-    url = "http://www.quitte.de/dsp/caps_${version}.tar.bz2";
-    sha256 = "1jcq9y51vdnk93q27r566y9qmddvadhr4ddnvkiypaq5rrdnqjg7";
+    url = "https://www.quitte.de/dsp/caps_${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   configurePhase = ''
diff --git a/pkgs/by-name/cd/cddiscid/package.nix b/pkgs/by-name/cd/cddiscid/package.nix
index 7360ec62239c..43d3f42b7d5e 100644
--- a/pkgs/by-name/cd/cddiscid/package.nix
+++ b/pkgs/by-name/cd/cddiscid/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.4";
 
   src = fetchurl {
-    url = "http://linukz.org/download/${pname}-${version}.tar.gz";
-    sha256 = "0qrcvn7227qaayjcd5rm7z0k5q89qfy5qkdgwr5pd7ih0va8rmpz";
+    url = "https://linukz.org/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installFlags = [
diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
index f6eec5e8cdb0..b8494d2bc63f 100644
--- a/pkgs/by-name/cf/cfr/package.nix
+++ b/pkgs/by-name/cf/cfr/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "0.152";
 
   src = fetchurl {
-    url = "http://www.benf.org/other/cfr/cfr_${version}.jar";
-    sha256 = "sha256-9obo897Td9e8h9IWqQ6elRLfQVbnWwbGVaFmSK6HZbI=";
+    url = "https://www.benf.org/other/cfr/cfr_${version}.jar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ch/chntpw/package.nix b/pkgs/by-name/ch/chntpw/package.nix
index 28f72fbd0285..8e4132a95e27 100644
--- a/pkgs/by-name/ch/chntpw/package.nix
+++ b/pkgs/by-name/ch/chntpw/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "140201";
 
   src = fetchurl {
-    url = "http://pogostick.net/~pnh/ntpasswd/chntpw-source-${version}.zip";
-    sha256 = "1k1cxsj0221dpsqi5yibq2hr7n8xywnicl8yyaicn91y8h2hkqln";
+    url = "https://pogostick.net/~pnh/ntpasswd/chntpw-source-${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/ci/ciopfs/package.nix b/pkgs/by-name/ci/ciopfs/package.nix
index b2f0c62fc109..4446271c91f6 100644
--- a/pkgs/by-name/ci/ciopfs/package.nix
+++ b/pkgs/by-name/ci/ciopfs/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "0.4";
 
   src = fetchurl {
-    url = "http://www.brain-dump.org/projects/ciopfs/ciopfs-${version}.tar.gz";
-    sha256 = "0sr9i9b3qfwbfvzvk00yrrg3x2xqk1njadbldkvn7hwwa4z5bm9l";
+    url = "https://www.brain-dump.org/projects/ciopfs/ciopfs-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/cl/cl-launch/package.nix b/pkgs/by-name/cl/cl-launch/package.nix
index 9bb52885449c..e1a4bba99d9d 100644
--- a/pkgs/by-name/cl/cl-launch/package.nix
+++ b/pkgs/by-name/cl/cl-launch/package.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   version = "4.1.4.1";
 
   src = fetchurl {
-    url = "http://common-lisp.net/project/xcvb/cl-launch/cl-launch-${version}.tar.gz";
-    sha256 = "sha256-v5aURs2Verhn2HmGiijvY9br20OTPFrOGBWsb6cHhSQ=";
+    url = "https://common-lisp.net/project/xcvb/cl-launch/cl-launch-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/cm/cmt/package.nix b/pkgs/by-name/cm/cmt/package.nix
index 87caa2d32603..95b92d9dbba3 100644
--- a/pkgs/by-name/cm/cmt/package.nix
+++ b/pkgs/by-name/cm/cmt/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.18";
 
   src = fetchurl {
-    url = "http://www.ladspa.org/download/cmt_${version}.tgz";
-    sha256 = "sha256-qC+GNt4fSto4ahmaAXqc13Wkm0nnFrEejdP3I8k99so=";
+    url = "https://www.ladspa.org/download/cmt_${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ ladspaH ];
diff --git a/pkgs/by-name/cn/cnstrokeorder/package.nix b/pkgs/by-name/cn/cnstrokeorder/package.nix
index d6908d08ecf7..b81708f46375 100644
--- a/pkgs/by-name/cn/cnstrokeorder/package.nix
+++ b/pkgs/by-name/cn/cnstrokeorder/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation rec {
   version = "0.0.4.7";
 
   src = fetchurl {
-    url = "http://rtega.be/chmn/CNstrokeorder-${version}.ttf";
-    hash = "sha256-YYtOcUvt1V0DwAs/vf9KltcmYCFJNirvwjGyOK4JpIY=";
+    url = "https://rtega.be/chmn/CNstrokeorder-${version}.ttf";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/co/collapseos-cvm/package.nix b/pkgs/by-name/co/collapseos-cvm/package.nix
index 3d5a89de1744..748467bc8542 100644
--- a/pkgs/by-name/co/collapseos-cvm/package.nix
+++ b/pkgs/by-name/co/collapseos-cvm/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "collapseos-cvm";
   version = "20220316";
   src = fetchurl {
-    url = "http://collapseos.org/files/collapseos-${version}.tar.gz";
-    hash = "sha256-8bt6wj93T82K9fqtuC/mctkMCzfvW0taxv6QAKeJb5g=";
+    url = "https://collapseos.org/files/collapseos-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   buildInputs = [ ncurses ];
   sourceRoot = "cvm";
diff --git a/pkgs/by-name/co/corosync/package.nix b/pkgs/by-name/co/corosync/package.nix
index b3bf4bd5c463..9f5092bb93d9 100644
--- a/pkgs/by-name/co/corosync/package.nix
+++ b/pkgs/by-name/co/corosync/package.nix
@@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
   version = "3.1.9";
 
   src = fetchurl {
-    url = "http://build.clusterlabs.org/corosync/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-IDNUu93uGpezxQoHbq6JxjX0Bt1nTMrvyUu5CSrNlTU=";
+    url = "https://build.clusterlabs.org/corosync/releases/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/cp/cpuid/package.nix b/pkgs/by-name/cp/cpuid/package.nix
index 31a0db378678..7c017bbc67f3 100644
--- a/pkgs/by-name/cp/cpuid/package.nix
+++ b/pkgs/by-name/cp/cpuid/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "20250513";
 
   src = fetchurl {
-    url = "http://etallen.com/cpuid/${pname}-${version}.src.tar.gz";
-    sha256 = "sha256-b0dKIrWEhIjkVLAaMduA65WNVWdLUzlTP8DmrreTYms=";
+    url = "https://etallen.com/cpuid/${pname}-${version}.src.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # For pod2man during the build process.
diff --git a/pkgs/by-name/cr/cryptoverif/package.nix b/pkgs/by-name/cr/cryptoverif/package.nix
index e23707651298..5d95a5a2e70e 100644
--- a/pkgs/by-name/cr/cryptoverif/package.nix
+++ b/pkgs/by-name/cr/cryptoverif/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.11";
 
   src = fetchurl {
-    url = "http://prosecco.gforge.inria.fr/personal/bblanche/cryptoverif/cryptoverif${finalAttrs.version}.tar.gz";
-    hash = "sha256-duc7t0Qpr1Z2FZEoufdQ7kcBlLbXHO+r9ivEgUxqK9s=";
+    url = "https://prosecco.gforge.inria.fr/personal/bblanche/cryptoverif/cryptoverif${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   /*
diff --git a/pkgs/by-name/cu/cups-dymo/package.nix b/pkgs/by-name/cu/cups-dymo/package.nix
index f1556eb1fd5c..d15d8d45ad2c 100644
--- a/pkgs/by-name/cu/cups-dymo/package.nix
+++ b/pkgs/by-name/cu/cups-dymo/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   dl-name = "dymo-cups-drivers-1.4.0";
 
   src = fetchurl {
-    url = "http://download.dymo.com/dymo/Software/Download%20Drivers/Linux/Download/${dl-name}.tar.gz";
-    sha256 = "0wagsrz3q7yrkzb5ws0m5faq68rqnqfap9p98sgk5jl6x7krf1y6";
+    url = "https://download.dymo.com/dymo/Software/Download%20Drivers/Linux/Download/${dl-name}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ cups ];
diff --git a/pkgs/by-name/cu/cups-toshiba-estudio/package.nix b/pkgs/by-name/cu/cups-toshiba-estudio/package.nix
index e73abb435ff2..b7600958d4b1 100644
--- a/pkgs/by-name/cu/cups-toshiba-estudio/package.nix
+++ b/pkgs/by-name/cu/cups-toshiba-estudio/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation {
   version = "7.89";
 
   src = fetchurl {
-    url = "http://business.toshiba.com/downloads/KB/f1Ulds/15178/TOSHIBA_ColorMFP_CUPS.tar";
-    sha256 = "0qz4r7q55i0adf4fv3aqnfqgi2pz3jb1jixkqm9x6nk4vanyjf4r";
+    url = "https://business.toshiba.com/downloads/KB/f1Ulds/15178/TOSHIBA_ColorMFP_CUPS.tar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ perl ];
diff --git a/pkgs/by-name/cu/cutee/package.nix b/pkgs/by-name/cu/cutee/package.nix
index a25111f7a3dd..0bf360d38843 100644
--- a/pkgs/by-name/cu/cutee/package.nix
+++ b/pkgs/by-name/cu/cutee/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.4.2";
 
   src = fetchurl {
-    url = "http://www.codesink.org/download/${pname}-${version}.tar.gz";
-    sha256 = "18bzvhzx8k24mpcim5669n3wg9hd0sfsxj8zjpbr24hywrlppgc2";
+    url = "https://www.codesink.org/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildFlags = [ "cutee" ];
diff --git a/pkgs/by-name/cv/cvsq/package.nix b/pkgs/by-name/cv/cvsq/package.nix
index 13f7ee5547d4..898ffb412d7a 100644
--- a/pkgs/by-name/cv/cvsq/package.nix
+++ b/pkgs/by-name/cv/cvsq/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "1.11";
 
   src = fetchurl {
-    url = "http://www.linta.de/~aehlig/cvsq/cvsq-${version}.tgz";
-    sha256 = "0491k4skk3jyyd6plp2kcihmxxav9rsch7vd1yi697m2fqckp5ws";
+    url = "https://www.linta.de/~aehlig/cvsq/cvsq-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/da/daemon/package.nix b/pkgs/by-name/da/daemon/package.nix
index 3a323e12f277..8bdb80e2e0b1 100644
--- a/pkgs/by-name/da/daemon/package.nix
+++ b/pkgs/by-name/da/daemon/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "0.8.4";
 
   src = fetchurl {
-    url = "http://libslack.org/daemon/download/daemon-${version}.tar.gz";
-    sha256 = "sha256-+iiFmtNBywoLASwRwnGBT4cEggE7SfcQYAMh03mIfNE=";
+    url = "https://libslack.org/daemon/download/daemon-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   makeFlags = [
diff --git a/pkgs/by-name/dd/dd_rescue/package.nix b/pkgs/by-name/dd/dd_rescue/package.nix
index 89cd111b46fc..13880c531442 100644
--- a/pkgs/by-name/dd/dd_rescue/package.nix
+++ b/pkgs/by-name/dd/dd_rescue/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   pname = "dd_rescue";
 
   src = fetchurl {
-    hash = "sha256-YB3gyUX/8dsFfIbGUWX5rvRuIa2q9E4LOCtEOz+z/bk=";
-    url = "http://www.garloff.de/kurt/linux/ddrescue/${pname}-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    url = "https://www.garloff.de/kurt/linux/ddrescue/${pname}-${version}.tar.bz2";
   };
 
   dd_rhelp_src = fetchurl {
diff --git a/pkgs/by-name/de/dell-530cdn/package.nix b/pkgs/by-name/de/dell-530cdn/package.nix
index 6c72c3498c98..3bd3d093d87b 100644
--- a/pkgs/by-name/de/dell-530cdn/package.nix
+++ b/pkgs/by-name/de/dell-530cdn/package.nix
@@ -8,8 +8,8 @@ let
   version = "1.3-1";
 
   src = fetchurl {
-    url = "http://downloads.dell.com/printer/Dell-5130cdn-Color-Laser-${version}.noarch.rpm";
-    sha256 = "0pj32sj6jcdnpa5v75af0hnvx4z0ky0m1k2522cfdx4cb1r2lna9";
+    url = "https://downloads.dell.com/printer/Dell-5130cdn-Color-Laser-${version}.noarch.rpm";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 runCommand "Dell-5130cdn-Color-Laser-1.3-1" { } ''
diff --git a/pkgs/by-name/de/detach/package.nix b/pkgs/by-name/de/detach/package.nix
index a9025beaee11..a3ac57b17118 100644
--- a/pkgs/by-name/de/detach/package.nix
+++ b/pkgs/by-name/de/detach/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "0.2.3";
 
   src = fetchzip {
-    url = "http://inglorion.net/download/detach-${version}.tar.bz2";
-    hash = "sha256-nnhJGtmPlTeqM20FAKRyhhSMViTXFpQT0A1ol4lhsoc=";
+    url = "https://inglorion.net/download/detach-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
diff --git a/pkgs/by-name/dj/djbdns/package.nix b/pkgs/by-name/dj/djbdns/package.nix
index 196da74cc64d..255e1fcee47e 100644
--- a/pkgs/by-name/dj/djbdns/package.nix
+++ b/pkgs/by-name/dj/djbdns/package.nix
@@ -11,8 +11,8 @@ let
   version = "1.05";
 
   manSrc = fetchurl {
-    url = "http://smarden.org/pape/djb/manpages/djbdns-${version}-man-20031023.tar.gz";
-    sha256 = "0sg51gjy6j1hnrra406q1qhf5kvk1m00y8qqhs6r0a699gqmh75s";
+    url = "https://smarden.org/pape/djb/manpages/djbdns-${version}-man-20031023.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
 in
diff --git a/pkgs/by-name/dj/djvu2pdf/package.nix b/pkgs/by-name/dj/djvu2pdf/package.nix
index cb2e4fe7cdaa..64f1fa081a5a 100644
--- a/pkgs/by-name/dj/djvu2pdf/package.nix
+++ b/pkgs/by-name/dj/djvu2pdf/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   pname = "djvu2pdf";
 
   src = fetchurl {
-    url = "http://0x2a.at/site/projects/djvu2pdf/djvu2pdf-${version}.tar.gz";
-    sha256 = "0v2ax30m7j1yi4m02nzn9rc4sn4vzqh5vywdh96r64j4pwvn5s5g";
+    url = "https://0x2a.at/site/projects/djvu2pdf/djvu2pdf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/dm/dmd/binary.nix b/pkgs/by-name/dm/dmd/binary.nix
index 096580ea4a23..b62536674fa5 100644
--- a/pkgs/by-name/dm/dmd/binary.nix
+++ b/pkgs/by-name/dm/dmd/binary.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation {
 
   src = fetchurl rec {
     name = "dmd.${version}.${OS}.tar.xz";
-    url = "http://downloads.dlang.org/releases/2.x/${version}/${name}";
-    sha256 = hashes.${OS} or (throw "missing bootstrap sha256 for OS ${OS}");
+    url = "https://downloads.dlang.org/releases/2.x/${version}/${name}";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/do/docbook2mdoc/package.nix b/pkgs/by-name/do/docbook2mdoc/package.nix
index 4a87e025ce99..d695b0874b81 100644
--- a/pkgs/by-name/do/docbook2mdoc/package.nix
+++ b/pkgs/by-name/do/docbook2mdoc/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "0.0.9";
 
   src = fetchurl {
-    url = "http://mdocml.bsd.lv/docbook2mdoc/snapshots/docbook2mdoc-${version}.tgz";
-    sha256 = "07il80sg89xf6ym4bry6hxdacfzqgbwkxzyf7bjaihmw5jj0lclk";
+    url = "https://mdocml.bsd.lv/docbook2mdoc/snapshots/docbook2mdoc-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ expat.dev ];
diff --git a/pkgs/by-name/do/docbook5/package.nix b/pkgs/by-name/do/docbook5/package.nix
index d6db5ec896f2..ea8217930831 100644
--- a/pkgs/by-name/do/docbook5/package.nix
+++ b/pkgs/by-name/do/docbook5/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "5.0.1";
 
   src = fetchurl {
-    url = "http://www.docbook.org/xml/${version}/docbook-${version}.zip";
-    sha256 = "1iz3hq1lqgnshvlz4j9gvh4jy1ml74qf90vqf2ikbq0h4i2xzybs";
+    url = "https://www.docbook.org/xml/${version}/docbook-${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index c7443c99ce15..01bb8d0f63ff 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "duktape";
   version = "2.7.0";
   src = fetchurl {
-    url = "http://duktape.org/duktape-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-kPjS+otVZ8aJmDDd7ywD88J5YLEayiIvoXqnrGE8KJA=";
+    url = "https://duktape.org/duktape-${finalAttrs.version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # https://github.com/svaarala/duktape/issues/2464
diff --git a/pkgs/by-name/eb/ebtables/package.nix b/pkgs/by-name/eb/ebtables/package.nix
index 56afed5ce29c..cea1ac2aaf24 100644
--- a/pkgs/by-name/eb/ebtables/package.nix
+++ b/pkgs/by-name/eb/ebtables/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.0.11";
 
   src = fetchurl {
-    url = "http://ftp.netfilter.org/pub/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0apxgmkhsk3vxn9q3libxn3dgrdljrxyy4mli2gk49m7hi3na7xp";
+    url = "https://ftp.netfilter.org/pub/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   makeFlags = [
diff --git a/pkgs/by-name/ec/ec2-api-tools/package.nix b/pkgs/by-name/ec/ec2-api-tools/package.nix
index 372ffd0e7d95..af44fa837217 100644
--- a/pkgs/by-name/ec/ec2-api-tools/package.nix
+++ b/pkgs/by-name/ec/ec2-api-tools/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "1.7.5.1";
 
   src = fetchurl {
-    url = "http://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
-    sha256 = "sha256-hRq+MEA+4chqPr3d9bS//X70tYcRBTD+rfAJVNmuLzo=";
+    url = "https://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 5bbb87b125c5..1db6950426c8 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
   version = pVersion;
 
   src = fetchurl {
-    url = "http://ftp.halifax.rwth-aachen.de/eclipse//mat/${baseVersion}/rcp/MemoryAnalyzer-${version}-linux.gtk.x86_64.zip";
-    sha256 = "sha256-icmo5zdK0XaH32kXwZUVaQ0VPSGEgvlLr7v7PtdbmCg=";
+    url = "https://ftp.halifax.rwth-aachen.de/eclipse//mat/${baseVersion}/rcp/MemoryAnalyzer-${version}-linux.gtk.x86_64.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   desktopItem = makeDesktopItem {
diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 21fd5c4faff5..cdb0e2b23e70 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -19,8 +19,8 @@ let
   };
 
   music_src = fetchurl {
-    url = "http://www.emhsoft.com/singularity/endgame-singularity-music-007.zip";
-    sha256 = "0vf2qaf66jh56728pq1zbnw50yckjz6pf6c6qw6dl7vk60kkqnpb";
+    url = "https://www.emhsoft.com/singularity/endgame-singularity-music-007.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 
diff --git a/pkgs/by-name/er/ergoscf/package.nix b/pkgs/by-name/er/ergoscf/package.nix
index d074d974c123..27675481ff51 100644
--- a/pkgs/by-name/er/ergoscf/package.nix
+++ b/pkgs/by-name/er/ergoscf/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "3.8.2";
 
   src = fetchurl {
-    url = "http://www.ergoscf.org/source/tarfiles/ergo-${version}.tar.gz";
-    sha256 = "sha256-U0NVREEZ8HI0Q0ZcbwvZsYA76PWMh7bqgDG1uaUc01c=";
+    url = "https://www.ergoscf.org/source/tarfiles/ergo-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ex/exonerate/package.nix b/pkgs/by-name/ex/exonerate/package.nix
index a0bff5fa0e6e..3fa85771b673 100644
--- a/pkgs/by-name/ex/exonerate/package.nix
+++ b/pkgs/by-name/ex/exonerate/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   pname = "exonerate";
 
   src = fetchurl {
-    url = "http://ftp.ebi.ac.uk/pub/software/vertebrategenomics/exonerate/${pname}-${version}.tar.gz";
-    sha256 = "0hj0m9xygiqsdxvbg79wq579kbrx1mdrabi2bzqz2zn9qwfjcjgq";
+    url = "https://ftp.ebi.ac.uk/pub/software/vertebrategenomics/exonerate/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   doCheck = true;
diff --git a/pkgs/by-name/fa/fairymax/package.nix b/pkgs/by-name/fa/fairymax/package.nix
index 572d5505c20d..23f16c37e909 100644
--- a/pkgs/by-name/fa/fairymax/package.nix
+++ b/pkgs/by-name/fa/fairymax/package.nix
@@ -9,13 +9,13 @@ stdenv.mkDerivation rec {
   version = "4.8";
 
   src = fetchurl {
-    url = "http://home.hccnet.nl/h.g.muller/fmax4_8w.c";
-    hash = "sha256-ikn+CA5lxtDYSDT+Nsv1tfORhKW6/vlmHcGAT9SFfQc=";
+    url = "https://home.hccnet.nl/h.g.muller/fmax4_8w.c";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   ini = fetchurl {
-    url = "http://home.hccnet.nl/h.g.muller/fmax.ini";
-    hash = "sha256-lh2ivXx4jNdWn3pT1WKKNEvkVQ31JfdDx+vqNx44nf8=";
+    url = "https://home.hccnet.nl/h.g.muller/fmax.ini";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   unpackPhase = ''
diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index 4ca40d8af55d..977b4f4f7574 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "3.4.3";
 
   src = fetchurl {
-    url = "http://fastjet.fr/repo/fastjet-${version}.tar.gz";
-    hash = "sha256-zBdUcb+rhla4xhg6jl6a0F1fdQbkbzISqagjCQW49qM=";
+    url = "https://fastjet.fr/repo/fastjet-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/fc/fcrackzip/package.nix b/pkgs/by-name/fc/fcrackzip/package.nix
index 6c495702ba8d..25f729fc354f 100644
--- a/pkgs/by-name/fc/fcrackzip/package.nix
+++ b/pkgs/by-name/fc/fcrackzip/package.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   pname = "fcrackzip";
   version = "1.0";
   src = fetchurl {
-    url = "http://oldhome.schmorp.de/marc/data/${pname}-${version}.tar.gz";
-    sha256 = "0l1qsk949vnz18k4vjf3ppq8p497966x4c7f2yx18x8pk35whn2a";
+    url = "https://oldhome.schmorp.de/marc/data/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   CFLAGS = "-std=gnu89";
diff --git a/pkgs/by-name/fi/fil-plugins/package.nix b/pkgs/by-name/fi/fil-plugins/package.nix
index 73d3ff0c0b33..8328d72ad18c 100644
--- a/pkgs/by-name/fi/fil-plugins/package.nix
+++ b/pkgs/by-name/fi/fil-plugins/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3.0";
 
   src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/FIL-plugins-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-HAvycSEZZfZwoVp3g7QWcwfbdyZKwWJKBuVmeWTajuk=";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/FIL-plugins-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ ladspaH ];
diff --git a/pkgs/by-name/fl/flexibee/package.nix b/pkgs/by-name/fl/flexibee/package.nix
index a593132020aa..a3ff6c67e503 100644
--- a/pkgs/by-name/fl/flexibee/package.nix
+++ b/pkgs/by-name/fl/flexibee/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchurl {
-    url = "http://download.flexibee.eu/download/${majorVersion}/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-WorRyfjWucV8UhAjvuW+22CRzPcz5tjXF7Has4wrLMI=";
+    url = "https://download.flexibee.eu/download/${majorVersion}/${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/fl/flpsed/package.nix b/pkgs/by-name/fl/flpsed/package.nix
index cfa8f3d05124..1d22b739fad5 100644
--- a/pkgs/by-name/fl/flpsed/package.nix
+++ b/pkgs/by-name/fl/flpsed/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "0.7.3";
 
   src = fetchurl {
-    url = "http://www.flpsed.org/${pname}-${version}.tar.gz";
-    sha256 = "0vngqxanykicabhfdznisv82k5ypkxwg0s93ms9ribvhpm8vf2xp";
+    url = "https://www.flpsed.org/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ fltk13 ];
diff --git a/pkgs/by-name/fo/fondu/package.nix b/pkgs/by-name/fo/fondu/package.nix
index e13ce1b4920f..471d2103e699 100644
--- a/pkgs/by-name/fo/fondu/package.nix
+++ b/pkgs/by-name/fo/fondu/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "fondu";
 
   src = fetchurl {
-    url = "http://fondu.sourceforge.net/fondu_src-${version}.tgz";
-    sha256 = "152prqad9jszjmm4wwqrq83zk13ypsz09n02nrk1gg0fcxfm7fr2";
+    url = "https://fondu.sourceforge.net/fondu_src-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/ge/gentium-book-basic/package.nix b/pkgs/by-name/ge/gentium-book-basic/package.nix
index c16887b53f31..9039eaa1ff5c 100644
--- a/pkgs/by-name/ge/gentium-book-basic/package.nix
+++ b/pkgs/by-name/ge/gentium-book-basic/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation rec {
   version = "1.102";
 
   src = fetchzip {
-    url = "http://software.sil.org/downloads/r/gentium/GentiumBasic_${lib.versions.major version}${lib.versions.minor version}.zip";
-    hash = "sha256-oCmpl95MJRfCV25cg/4cf8AwQWnoymXasSss1ziOPoE=";
+    url = "https://software.sil.org/downloads/r/gentium/GentiumBasic_${lib.versions.major version}${lib.versions.minor version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ge/gentium-book/package.nix b/pkgs/by-name/ge/gentium-book/package.nix
index 30080ccce838..aa9755fe0af7 100644
--- a/pkgs/by-name/ge/gentium-book/package.nix
+++ b/pkgs/by-name/ge/gentium-book/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "7.000";
 
   src = fetchzip {
-    url = "http://software.sil.org/downloads/r/gentium/GentiumBook-${finalAttrs.version}.zip";
-    hash = "sha256-A/QZX8OYrifaxChC08SNOaspdnSr8PxOtYgFAwUc5WY=";
+    url = "https://software.sil.org/downloads/r/gentium/GentiumBook-${finalAttrs.version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ge/gentium-plus/package.nix b/pkgs/by-name/ge/gentium-plus/package.nix
index cd043d91e477..f44c92785539 100644
--- a/pkgs/by-name/ge/gentium-plus/package.nix
+++ b/pkgs/by-name/ge/gentium-plus/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "6.200";
 
   src = fetchzip {
-    url = "http://software.sil.org/downloads/r/gentium/GentiumPlus-${finalAttrs.version}.zip";
-    hash = "sha256-gpVOtmF4Kp3y1Rm00c4o3WQEskO7mY1Z5SVaYHI0hzg=";
+    url = "https://software.sil.org/downloads/r/gentium/GentiumPlus-${finalAttrs.version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ge/gentium/package.nix b/pkgs/by-name/ge/gentium/package.nix
index 86af847e9793..5410cbb9aedc 100644
--- a/pkgs/by-name/ge/gentium/package.nix
+++ b/pkgs/by-name/ge/gentium/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "7.000";
 
   src = fetchzip {
-    url = "http://software.sil.org/downloads/r/gentium/Gentium-${finalAttrs.version}.zip";
-    hash = "sha256-RBBecFdi/yyFfBk1CcQebOuAdKNUczpwOP52zVtbc2o=";
+    url = "https://software.sil.org/downloads/r/gentium/Gentium-${finalAttrs.version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
index 4eee5368c2b9..09e86e75205c 100644
--- a/pkgs/by-name/ge/getopt/package.nix
+++ b/pkgs/by-name/ge/getopt/package.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   pname = "getopt";
   version = "1.1.6";
   src = fetchurl {
-    url = "http://frodo.looijaard.name/system/files/software/getopt/getopt-${version}.tar.gz";
-    sha256 = "1zn5kp8ar853rin0ay2j3p17blxy16agpp8wi8wfg4x98b31vgyh";
+    url = "https://frodo.looijaard.name/system/files/software/getopt/getopt-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # This should be fine on Linux and Darwin. Clang 16 requires it because otherwise getopt will
diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index a4b202e829da..b20299e4c8ea 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "0.6.2";
 
   src = fetchurl {
-    url = "http://home.math.au.dk/jensen/software/gfan/gfan${version}.tar.gz";
-    sha256 = "02pihqb1lb76a0xbfwjzs1cd6ay3ldfxsm8dvsbl6qs3vkjxax56";
+    url = "https://home.math.au.dk/jensen/software/gfan/gfan${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches =
diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
index efd8202a761e..ffff31ad49c1 100644
--- a/pkgs/by-name/gf/gfie/package.nix
+++ b/pkgs/by-name/gf/gfie/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.2";
 
   src = fetchurl {
-    url = "http://greenfishsoftware.org/dl/gfie/gfie-${finalAttrs.version}.deb";
-    hash = "sha256-hyL0t66jRTVF1Hq2FRUobsfjLGmYgsMGDE/DBdoXhCI=";
+    url = "https://greenfishsoftware.org/dl/gfie/gfie-${finalAttrs.version}.deb";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   unpackCmd = "dpkg -x $curSrc source";
diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
index 99bdbe267416..d80c1eb0e200 100644
--- a/pkgs/by-name/gk/gkrellm/package.nix
+++ b/pkgs/by-name/gk/gkrellm/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.4.0";
 
   src = fetchurl {
-    url = "http://gkrellm.srcbox.net/releases/gkrellm-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-b4NmV2C5Nq1LVfkYKx7HYB+vOKDyXqHkvdyZZQiPAy0=";
+    url = "https://gkrellm.srcbox.net/releases/gkrellm-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gl/gl2ps/package.nix b/pkgs/by-name/gl/gl2ps/package.nix
index f1a5a9746f4f..6c928a4b8aa6 100644
--- a/pkgs/by-name/gl/gl2ps/package.nix
+++ b/pkgs/by-name/gl/gl2ps/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "1.4.2";
 
   src = fetchurl {
-    url = "http://geuz.org/gl2ps/src/${pname}-${version}.tgz";
-    sha256 = "1sgzv547h7hrskb9qd0x5yp45kmhvibjwj2mfswv95lg070h074d";
+    url = "https://geuz.org/gl2ps/src/${pname}-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gl/globulation2/package.nix b/pkgs/by-name/gl/globulation2/package.nix
index f603987a9b06..34a03e1e8996 100644
--- a/pkgs/by-name/gl/globulation2/package.nix
+++ b/pkgs/by-name/gl/globulation2/package.nix
@@ -22,9 +22,9 @@ let
   version = "0.9.4";
   patchlevel = "4";
   tutorial4patch = fetchurl {
-    url = "http://bugs.debian.org/cgi-bin/bugreport.cgi?msg=34;filename=tutorial-part4.map.bspatch;att=1;bug=595448";
+    url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?msg=34;filename=tutorial-part4.map.bspatch;att=1;bug=595448";
     name = "globulation2-tutorial4-map-patch-debian.bspatch";
-    sha256 = "d3511ac0f822d512c42abd34b3122f2990862d3d0af6ce464ff372f5bd7f35e9";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 6b997ece78f5..64a0970feb40 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -279,8 +279,8 @@ let
     version = "138.0.7204.93";
 
     src = fetchurl {
-      url = "http://dl.google.com/release2/chrome/k3cs4pgesvh4zq3jml7x52esia_138.0.7204.93/GoogleChrome-138.0.7204.93.dmg";
-      hash = "sha256-IEcwjrtNMMSjwNCrINjXRbnSI0Uf2JKtA+KwvQc5Fhc=";
+      url = "https://dl.google.com/release2/chrome/k3cs4pgesvh4zq3jml7x52esia_138.0.7204.93/GoogleChrome-138.0.7204.93.dmg";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index 14a6a5ed14f5..563540762f0f 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "gorilla1537_64.bin";
-    url = "http://gorilla.dp100.com/downloads/gorilla1537_64.bin";
-    sha256 = "19ir6x4c01825hpx2wbbcxkk70ymwbw4j03v8b2xc13ayylwzx0r";
+    url = "https://gorilla.dp100.com/downloads/gorilla1537_64.bin";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gr/grepcidr/package.nix b/pkgs/by-name/gr/grepcidr/package.nix
index 0d1ec5f64822..742ad1373a2c 100644
--- a/pkgs/by-name/gr/grepcidr/package.nix
+++ b/pkgs/by-name/gr/grepcidr/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.0";
 
   src = fetchurl {
-    url = "http://www.pc-tools.net/files/unix/${pname}-${version}.tar.gz";
-    sha256 = "1yzpa1nigmmp4hir6377hrkpp0z6jnxgccaw2jbqgydbglvnm231";
+    url = "https://www.pc-tools.net/files/unix/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index aaf2adb8ebe5..3a78ca30b3ac 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -9,9 +9,9 @@ stdenvNoCC.mkDerivation rec {
   version = "2.005";
 
   src = fetchzip {
-    url = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg-${version}otf.zip";
+    url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg-${version}otf.zip";
     stripRoot = false;
-    hash = "sha256-+6IufuFf+IoLXoZEPlfHUNgRhKrQNBEZ1OwPD9/uOjg=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/he/hepmc2/package.nix b/pkgs/by-name/he/hepmc2/package.nix
index 6944031910ed..d394397f8913 100644
--- a/pkgs/by-name/he/hepmc2/package.nix
+++ b/pkgs/by-name/he/hepmc2/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "2.06.11";
 
   src = fetchurl {
-    url = "http://hepmc.web.cern.ch/hepmc/releases/HepMC-${version}.tar.gz";
-    sha256 = "1pp89bs05nv60wjk1690ndwh4dsd5mk20bzsd4a2lklysdifvb6f";
+    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/hp/hpcg/package.nix b/pkgs/by-name/hp/hpcg/package.nix
index 7a02f5adad8f..3be067f11246 100644
--- a/pkgs/by-name/hp/hpcg/package.nix
+++ b/pkgs/by-name/hp/hpcg/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "3.1";
 
   src = fetchurl {
-    url = "http://www.hpcg-benchmark.org/downloads/hpcg-${version}.tar.gz";
-    sha256 = "197lw2nwmzsmfsbvgvi8z7kj69n374kgfzzp8pkmk7mp2vkk991k";
+    url = "https://www.hpcg-benchmark.org/downloads/hpcg-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ mpi ];
diff --git a/pkgs/by-name/ic/icecast/package.nix b/pkgs/by-name/ic/icecast/package.nix
index 5affabed1b52..ca96ecd18f2d 100644
--- a/pkgs/by-name/ic/icecast/package.nix
+++ b/pkgs/by-name/ic/icecast/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "2.4.4";
 
   src = fetchurl {
-    url = "http://downloads.xiph.org/releases/icecast/icecast-${version}.tar.gz";
-    sha256 = "0i2d9rhav0x6js2qhjf5iy6j2a7f0d11ail0lfv40hb1kygrgda9";
+    url = "https://downloads.xiph.org/releases/icecast/icecast-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ic/iconnamingutils/package.nix b/pkgs/by-name/ic/iconnamingutils/package.nix
index c85b060b4cc6..67cc4cec2666 100644
--- a/pkgs/by-name/ic/iconnamingutils/package.nix
+++ b/pkgs/by-name/ic/iconnamingutils/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "0.8.90";
 
   src = fetchurl {
-    url = "http://tango.freedesktop.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "071fj2jm5kydlz02ic5sylhmw6h2p3cgrm3gwdfabinqkqcv4jh4";
+    url = "https://tango.freedesktop.org/releases/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/if/ifmetric/package.nix b/pkgs/by-name/if/ifmetric/package.nix
index f6039f1f603e..c612195a247e 100644
--- a/pkgs/by-name/if/ifmetric/package.nix
+++ b/pkgs/by-name/if/ifmetric/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "0.3";
 
   src = fetchurl {
-    url = "http://0pointer.de/lennart/projects/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1v0s5x81jzwnnl7hr254d4nkyc8qcv983pzr6vqmbr9l9q553a0g";
+    url = "https://0pointer.de/lennart/projects/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ lynx ];
diff --git a/pkgs/by-name/if/iftop/package.nix b/pkgs/by-name/if/iftop/package.nix
index 2ba0eeef875f..dca9dd635e24 100644
--- a/pkgs/by-name/if/iftop/package.nix
+++ b/pkgs/by-name/if/iftop/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "1.0pre4";
 
   src = fetchurl {
-    url = "http://ex-parrot.com/pdw/iftop/download/iftop-${version}.tar.gz";
-    sha256 = "15sgkdyijb7vbxpxjavh5qm5nvyii3fqcg9mzvw7fx8s6zmfwczp";
+    url = "https://ex-parrot.com/pdw/iftop/download/iftop-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # Explicitly link against libgcc_s, to work around the infamous
diff --git a/pkgs/by-name/il/ilbc/package.nix b/pkgs/by-name/il/ilbc/package.nix
index e529e9b4c6d8..7ccf76708fa9 100644
--- a/pkgs/by-name/il/ilbc/package.nix
+++ b/pkgs/by-name/il/ilbc/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   script = ./extract-cfile.awk;
 
   rfc3951 = fetchurl {
-    url = "http://www.ietf.org/rfc/rfc3951.txt";
-    sha256 = "0zf4mvi3jzx6zjrfl2rbhl2m68pzbzpf1vbdmn7dqbfpcb67jpdy";
+    url = "https://www.ietf.org/rfc/rfc3951.txt";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/im/iml/package.nix b/pkgs/by-name/im/iml/package.nix
index ebcbc34ebee5..171d1e7063e3 100644
--- a/pkgs/by-name/im/iml/package.nix
+++ b/pkgs/by-name/im/iml/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   pname = "iml";
   version = "1.0.5";
   src = fetchurl {
-    url = "http://www.cs.uwaterloo.ca/~astorjoh/iml-${version}.tar.bz2";
-    sha256 = "0akwhhz9b40bz6lrfxpamp7r7wkk48p455qbn04mfnl9a1l6db8x";
+    url = "https://www.cs.uwaterloo.ca/~astorjoh/iml-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   buildInputs = [
     gmp
diff --git a/pkgs/by-name/in/inchi/package.nix b/pkgs/by-name/in/inchi/package.nix
index d738d62e1cd6..a8e64de1b409 100644
--- a/pkgs/by-name/in/inchi/package.nix
+++ b/pkgs/by-name/in/inchi/package.nix
@@ -12,8 +12,8 @@ let
   version = versionMajor + "." + versionMinor;
   removeDots = lib.replaceStrings [ "." ] [ "" ];
   src-doc = fetchurl {
-    url = "http://www.inchi-trust.org/download/${removeDots version}/INCHI-1-DOC.zip";
-    sha256 = "1kyda09i9p89xfq90ninwi7w13k1w3ljpl4gqdhpfhi5g8fgxx7f";
+    url = "https://www.inchi-trust.org/download/${removeDots version}/INCHI-1-DOC.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 stdenv.mkDerivation rec {
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchurl {
-    url = "http://www.inchi-trust.org/download/${removeDots version}/INCHI-1-SRC.zip";
-    sha256 = "1zbygqn0443p0gxwr4kx3m1bkqaj8x9hrpch3s41py7jq08f6x28";
+    url = "https://www.inchi-trust.org/download/${removeDots version}/INCHI-1-SRC.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
diff --git a/pkgs/by-name/io/iozone/package.nix b/pkgs/by-name/io/iozone/package.nix
index c0f95bfed150..2f28beed421f 100644
--- a/pkgs/by-name/io/iozone/package.nix
+++ b/pkgs/by-name/io/iozone/package.nix
@@ -24,13 +24,13 @@ stdenv.mkDerivation rec {
   version = "3.507";
 
   src = fetchurl {
-    url = "http://www.iozone.org/src/current/iozone${lib.replaceStrings [ "." ] [ "_" ] version}.tar";
-    hash = "sha256-HoCHraBW9dgBjuC8dmhtQW/CJR7QMDgFXb0K940eXOM=";
+    url = "https://www.iozone.org/src/current/iozone${lib.replaceStrings [ "." ] [ "_" ] version}.tar";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   license = fetchurl {
-    url = "http://www.iozone.org/docs/Iozone_License.txt";
-    hash = "sha256-O/8yztxKBI/UKs6vwv9mq16Rn3cf/UHpSxdVnAPVCYw=";
+    url = "https://www.iozone.org/docs/Iozone_License.txt";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preBuild = "pushd src/current";
diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 78c196c15f3c..54e4ce1affdc 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "2.0.7";
 
   src = fetchurl {
-    url = "http://files.itstool.org/${pname}/${pname}-${version}.tar.bz2";
-    hash = "sha256-a5p80poSu5VZj1dQ6HY87niDahogf4W3TYsydbJ+h8o=";
+    url = "https://files.itstool.org/${pname}/${pname}-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/it/itsx/package.nix b/pkgs/by-name/it/itsx/package.nix
index 0fdc25c2c77b..c18ebc6c2516 100644
--- a/pkgs/by-name/it/itsx/package.nix
+++ b/pkgs/by-name/it/itsx/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   pname = "itsx";
 
   src = fetchurl {
-    url = "http://microbiology.se/sw/ITSx_${version}.tar.gz";
-    sha256 = "0lrmy2n3ax7f208k0k8l3yz0j5cpz05hv4hx1nnxzn0c51z1pc31";
+    url = "https://microbiology.se/sw/ITSx_${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ja/jack_oscrolloscope/package.nix b/pkgs/by-name/ja/jack_oscrolloscope/package.nix
index 61f696842218..e90303882ce2 100644
--- a/pkgs/by-name/ja/jack_oscrolloscope/package.nix
+++ b/pkgs/by-name/ja/jack_oscrolloscope/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "0.7";
 
   src = fetchurl {
-    url = "http://das.nasophon.de/download/${pname}-${version}.tar.gz";
-    sha256 = "1pl55in0sj7h5r06n1v91im7d18pplvhbjhjm1fdl39zwnyxiash";
+    url = "https://das.nasophon.de/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/jc/jconvolver/package.nix b/pkgs/by-name/jc/jconvolver/package.nix
index 8ccf37a79f68..92a590844ddd 100644
--- a/pkgs/by-name/jc/jconvolver/package.nix
+++ b/pkgs/by-name/jc/jconvolver/package.nix
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
   };
 
   reverbs = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/jconvolver-reverbs.tar.bz2";
-    sha256 = "127aj211xfqp37c94d9cn0mmwzbjkj3f6br5gr67ckqirvsdkndi";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/jconvolver-reverbs.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   weird = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/weird.wav";
-    sha256 = "14xchdikx5k8zlgwglrqi168vki3n3rwhn73dkbj5qwh2ndrlyrc";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/weird.wav";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   porihall-sf = fetchurl {
diff --git a/pkgs/by-name/jd/jdom/package.nix b/pkgs/by-name/jd/jdom/package.nix
index 10fe91ba4f0b..2d753642402e 100644
--- a/pkgs/by-name/jd/jdom/package.nix
+++ b/pkgs/by-name/jd/jdom/package.nix
@@ -9,9 +9,9 @@ stdenv.mkDerivation rec {
   version = "2.0.6.1";
 
   src = fetchzip {
-    url = "http://www.jdom.org/dist/binary/jdom-${version}.zip";
+    url = "https://www.jdom.org/dist/binary/jdom-${version}.zip";
     stripRoot = false;
-    hash = "sha256-Y++mlO+7N5EU2NhRzLl5x5WXNqu/2tDO/NpNhfRegcg=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/jf/jflex/package.nix b/pkgs/by-name/jf/jflex/package.nix
index 0b1adfcf1fb7..452c52f16afa 100644
--- a/pkgs/by-name/jf/jflex/package.nix
+++ b/pkgs/by-name/jf/jflex/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.9.1";
 
   src = fetchurl {
-    url = "http://jflex.de/release/jflex-${version}.tar.gz";
-    sha256 = "sha256-4MHp7vkf9t8E1z+l6v8T86ArZ5/uFHTlzK4AciTfbfY=";
+    url = "https://jflex.de/release/jflex-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = "${pname}-${version}";
diff --git a/pkgs/by-name/jy/jython/package.nix b/pkgs/by-name/jy/jython/package.nix
index d3a6bd32af5d..cc306d8fb931 100644
--- a/pkgs/by-name/jy/jython/package.nix
+++ b/pkgs/by-name/jy/jython/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "2.7.4";
 
   src = fetchurl {
-    url = "http://search.maven.org/remotecontent?filepath=org/python/jython-standalone/${version}/jython-standalone-${version}.jar";
-    sha256 = "sha256-H7oXae/8yLGfXhBDa8gnShWM6YhVnyV5J8JMc7sTfzw=";
+    url = "https://search.maven.org/remotecontent?filepath=org/python/jython-standalone/${version}/jython-standalone-${version}.jar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ka/kawkab-mono-font/package.nix b/pkgs/by-name/ka/kawkab-mono-font/package.nix
index 9915f0ae52b4..a848adcf7403 100644
--- a/pkgs/by-name/ka/kawkab-mono-font/package.nix
+++ b/pkgs/by-name/ka/kawkab-mono-font/package.nix
@@ -9,9 +9,9 @@ stdenvNoCC.mkDerivation {
   version = "20151015";
 
   src = fetchzip {
-    url = "http://makkuk.com/kawkab-mono/downloads/kawkab-mono-0.1.zip";
+    url = "https://makkuk.com/kawkab-mono/downloads/kawkab-mono-0.1.zip";
     stripRoot = false;
-    hash = "sha256-arZTzXj7Ba5G4WF3eZVGNaONhOsYVPih9iBgsN/lg14=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ke/keyfuzz/package.nix b/pkgs/by-name/ke/keyfuzz/package.nix
index fe3380fd0652..7832b6456e31 100644
--- a/pkgs/by-name/ke/keyfuzz/package.nix
+++ b/pkgs/by-name/ke/keyfuzz/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation {
   };
 
   src = fetchurl {
-    url = "http://0pointer.de/lennart/projects/keyfuzz/keyfuzz-0.2.tar.gz";
-    sha256 = "0xv9ymivp8fnyc5xcyh1vamxnx90bzw66wlld813fvm6q2gsiknk";
+    url = "https://0pointer.de/lennart/projects/keyfuzz/keyfuzz-0.2.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   configureFlags = [
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index e11cba5e1a84..7c9aa12bb2ea 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -16,8 +16,8 @@ let
   pname = "kingstvis";
   version = "3.6.1";
   src = fetchzip {
-    url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
-    hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
+    url = "https://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 
diff --git a/pkgs/by-name/ky/kytea/package.nix b/pkgs/by-name/ky/kytea/package.nix
index a34a9c1f8638..6a0209ac3ab3 100644
--- a/pkgs/by-name/ky/kytea/package.nix
+++ b/pkgs/by-name/ky/kytea/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "0.4.7";
 
   src = fetchurl {
-    url = "http://www.phontron.com/kytea/download/${pname}-${version}.tar.gz";
-    sha256 = "0ilzzwn5vpvm65bnbyb9f5rxyxy3jmbafw9w0lgl5iad1ka36jjk";
+    url = "https://www.phontron.com/kytea/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [ ./gcc-O3.patch ];
diff --git a/pkgs/by-name/lc/lcab/package.nix b/pkgs/by-name/lc/lcab/package.nix
index dc7d018f2398..de381a4e7010 100644
--- a/pkgs/by-name/lc/lcab/package.nix
+++ b/pkgs/by-name/lc/lcab/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     # Original site is no longer available
-    url = "http://deb.debian.org/debian/pool/main/l/lcab/lcab_${finalAttrs.version}.orig.tar.gz";
-    hash = "sha256-Bl8sF5O2XyhHHA9xt88SCnBk8o0cRLB8q/SewOl/H8g=";
+    url = "https://deb.debian.org/debian/pool/main/l/lcab/lcab_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/le/lemon/package.nix b/pkgs/by-name/le/lemon/package.nix
index 6535e2f1fb1d..f035d002b451 100644
--- a/pkgs/by-name/le/lemon/package.nix
+++ b/pkgs/by-name/le/lemon/package.nix
@@ -8,13 +8,13 @@ let
 
   srcs = {
     lemon = fetchurl {
-      sha256 = "1c5pk2hz7j9hix5mpc38rwnm8dnlr2jqswf4lan6v78ccbyqzkjx";
-      url = "http://www.sqlite.org/src/raw/tool/lemon.c?name=680980c7935bfa1edec20c804c9e5ba4b1dd96f5";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      url = "https://www.sqlite.org/src/raw/tool/lemon.c?name=680980c7935bfa1edec20c804c9e5ba4b1dd96f5";
       name = "lemon.c";
     };
     lempar = fetchurl {
-      sha256 = "1ba13a6yh9j2cs1aw2fh4dxqvgf399gxq1gpp4sh8q0f2w6qiw3i";
-      url = "http://www.sqlite.org/src/raw/tool/lempar.c?name=01ca97f87610d1dac6d8cd96ab109ab1130e76dc";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      url = "https://www.sqlite.org/src/raw/tool/lempar.c?name=01ca97f87610d1dac6d8cd96ab109ab1130e76dc";
       name = "lempar.c";
     };
   };
diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 656aca8ddfa8..ad32fa399e00 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "0.11.1";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libaacs/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-qIqg6+TJinf3rv/ZKrPvZKxUjGuCLoJIqLkmclvqCjk=";
+    url = "https://get.videolan.org/libaacs/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libasyncns/package.nix b/pkgs/by-name/li/libasyncns/package.nix
index a13e3733ff96..e12bfc2d5074 100644
--- a/pkgs/by-name/li/libasyncns/package.nix
+++ b/pkgs/by-name/li/libasyncns/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.8";
 
   src = fetchurl {
-    url = "http://0pointer.de/lennart/projects/libasyncns/${pname}-${version}.tar.gz";
-    sha256 = "0x5b6lcic4cd7q0bx00x93kvpyzl7n2abbgvqbrlzrfb8vknc6jg";
+    url = "https://0pointer.de/lennart/projects/libasyncns/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/li/libatasmart/package.nix b/pkgs/by-name/li/libatasmart/package.nix
index c3e5c301b37c..fc540d0dee48 100644
--- a/pkgs/by-name/li/libatasmart/package.nix
+++ b/pkgs/by-name/li/libatasmart/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "0.19";
 
   src = fetchurl {
-    url = "http://0pointer.de/public/libatasmart-${version}.tar.xz";
-    sha256 = "138gvgdwk6h4ljrjsr09pxk1nrki4b155hqdzyr8mlk3bwsfmw31";
+    url = "https://0pointer.de/public/libatasmart-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/by-name/li/libbdplus/package.nix b/pkgs/by-name/li/libbdplus/package.nix
index c894a07eba1f..fb4d010c7be6 100644
--- a/pkgs/by-name/li/libbdplus/package.nix
+++ b/pkgs/by-name/li/libbdplus/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   version = "0.2.0";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libbdplus/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-uT7qPq7zPW6RVdLDSwaMUFSTqlpJNuYydPQ0KrD0Clg=";
+    url = "https://get.videolan.org/libbdplus/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 524a5cb908e7..400364d52eea 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   version = "0.30";
 
   src = fetchurl {
-    url = "http://0pointer.de/lennart/projects/libcanberra/${pname}-${version}.tar.xz";
-    sha256 = "0wps39h8rx2b00vyvkia5j40fkak3dpipp1kzilqla0cgvk73dn2";
+    url = "https://0pointer.de/lennart/projects/libcanberra/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/li/libdaemon/package.nix b/pkgs/by-name/li/libdaemon/package.nix
index 15b3790a3c94..22dba60d0a2c 100644
--- a/pkgs/by-name/li/libdaemon/package.nix
+++ b/pkgs/by-name/li/libdaemon/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.14";
 
   src = fetchurl {
-    url = "http://0pointer.de/lennart/projects/libdaemon/${pname}-${version}.tar.gz";
-    sha256 = "0d5qlq5ab95wh1xc87rqrh1vx6i8lddka1w3f1zcqvcqdxgyn8zx";
+    url = "https://0pointer.de/lennart/projects/libdaemon/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/li/libdvbpsi/package.nix b/pkgs/by-name/li/libdvbpsi/package.nix
index b8f6c3c15e7b..cc37b7519a9d 100644
--- a/pkgs/by-name/li/libdvbpsi/package.nix
+++ b/pkgs/by-name/li/libdvbpsi/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.3.3";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libdvbpsi/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "04h1l3vrkrdsrvkgzcr51adk10g6hxcxvgjphyyxz718ry5rkd82";
+    url = "https://get.videolan.org/libdvbpsi/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = {
diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index bd0db914c25a..5c2fc4991ca6 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.4.3";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libdvdcss/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-IzzJL13AHF06lvWzWCvn1c7lo1pS06CBWHRdPYYHAHk=";
+    url = "https://get.videolan.org/libdvdcss/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libertine-g/package.nix b/pkgs/by-name/li/libertine-g/package.nix
index 1608db181d9e..822e575d9a21 100644
--- a/pkgs/by-name/li/libertine-g/package.nix
+++ b/pkgs/by-name/li/libertine-g/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   version = "2012-01-16";
 
   src = fetchzip {
-    url = "http://www.numbertext.org/linux/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-    hash = "sha256-UGTB7jsI6peivCtEt96RCSi5XHCrnjCSs0Ud5bF7uxk=";
+    url = "https://www.numbertext.org/linux/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/li/libestr/package.nix b/pkgs/by-name/li/libestr/package.nix
index 4183c0e5e815..07e14c441aac 100644
--- a/pkgs/by-name/li/libestr/package.nix
+++ b/pkgs/by-name/li/libestr/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.1.11";
 
   src = fetchurl {
-    url = "http://libestr.adiscon.com/files/download/${pname}-${version}.tar.gz";
-    sha256 = "0910ifzcs8kpd3srrr4fvbacgh2zrc6yn7i4rwfj6jpzhlkjnqs6";
+    url = "https://libestr.adiscon.com/files/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
index 017d11322559..cc10d7b66894 100644
--- a/pkgs/by-name/li/libev/package.nix
+++ b/pkgs/by-name/li/libev/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "4.33";
 
   src = fetchurl {
-    url = "http://dist.schmorp.de/libev/Attic/${pname}-${version}.tar.gz";
-    sha256 = "1sjs4324is7fp21an4aas2z4dwsvs6z4xwrmp72vwpq1s6wbfzjh";
+    url = "https://dist.schmorp.de/libev/Attic/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index 9282997335d3..a15c3d2dbaa8 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation rec {
   version = "1.54.0";
 
   src = fetchurl {
-    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-D7f4Cnjx+OmLfqQWmauyXZiSjayG9TCmxftj0iOPFso=";
+    url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/li/libjpeg_original/package.nix b/pkgs/by-name/li/libjpeg_original/package.nix
index ce73a5955354..24f38ea27484 100644
--- a/pkgs/by-name/li/libjpeg_original/package.nix
+++ b/pkgs/by-name/li/libjpeg_original/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "9f";
 
   src = fetchurl {
-    url = "http://www.ijg.org/files/jpegsrc.v${finalAttrs.version}.tar.gz";
-    hash = "sha256-BHBcEQyyRpyqeftx+6PXv4NJFHBulkGkWJSFwfgyVls=";
+    url = "https://www.ijg.org/files/jpegsrc.v${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   configureFlags = lib.optional static "--enable-static --disable-shared";
diff --git a/pkgs/by-name/li/liblangtag/package.nix b/pkgs/by-name/li/liblangtag/package.nix
index 8022ca523003..4669d782cbe7 100644
--- a/pkgs/by-name/li/liblangtag/package.nix
+++ b/pkgs/by-name/li/liblangtag/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
 
   core_zip = fetchurl {
     # please update if an update is available
-    url = "http://www.unicode.org/Public/cldr/46/core.zip";
-    hash = "sha256-+86cInWGKtJmaPs0eD/mwznz2S3f61oQoXdftYGBoV0=";
+    url = "https://www.unicode.org/Public/cldr/46/core.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   language_subtag_registry = fetchurl {
diff --git a/pkgs/by-name/li/liblogging/package.nix b/pkgs/by-name/li/liblogging/package.nix
index 8ca62ab2e5d2..f37aa9bbb075 100644
--- a/pkgs/by-name/li/liblogging/package.nix
+++ b/pkgs/by-name/li/liblogging/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "1.0.6";
 
   src = fetchurl {
-    url = "http://download.rsyslog.com/liblogging/liblogging-${version}.tar.gz";
-    sha256 = "14xz00mq07qmcgprlj5b2r21ljgpa4sbwmpr6jm2wrf8wms6331k";
+    url = "https://download.rsyslog.com/liblogging/liblogging-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/li/liblognorm/package.nix b/pkgs/by-name/li/liblognorm/package.nix
index 0075d0fe5a85..6637d12c40b5 100644
--- a/pkgs/by-name/li/liblognorm/package.nix
+++ b/pkgs/by-name/li/liblognorm/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.0.6";
 
   src = fetchurl {
-    url = "http://www.liblognorm.com/files/download/liblognorm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-z/BX6FwiA4mS+e0S641OY8Ra31OlpR+qoyefYFgJ9vI=";
+    url = "https://www.liblognorm.com/files/download/liblognorm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index 693488d64db4..bbf894f69973 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.6";
 
   src = fetchurl {
-    url = "http://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-nF3gH3ucyuQMP2GdJqer7JmGwGw20mDBec7dBLiftGo=";
+    url = "https://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/li/libogg/package.nix b/pkgs/by-name/li/libogg/package.nix
index 14ad2231d3bf..67fe6efd52c5 100644
--- a/pkgs/by-name/li/libogg/package.nix
+++ b/pkgs/by-name/li/libogg/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.5";
 
   src = fetchurl {
-    url = "http://downloads.xiph.org/releases/ogg/libogg-${finalAttrs.version}.tar.xz";
-    sha256 = "01b7050bghdvbxvw0gzv588fn4a27zh42ljpwzm4vrf8dziipnf4";
+    url = "https://downloads.xiph.org/releases/ogg/libogg-${finalAttrs.version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/li/libpst/package.nix b/pkgs/by-name/li/libpst/package.nix
index aa52e2daa378..e8f4191bdb09 100644
--- a/pkgs/by-name/li/libpst/package.nix
+++ b/pkgs/by-name/li/libpst/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.6.76";
 
   src = fetchurl {
-    url = "http://www.five-ten-sg.com/libpst/packages/libpst-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PSkb7rvbSNK5NGCLwGGVtkHaY9Ko9eDThvLp1tBaC0I=";
+    url = "https://www.five-ten-sg.com/libpst/packages/libpst-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/libptytty/package.nix b/pkgs/by-name/li/libptytty/package.nix
index e9da99ff565d..7e71b3ba5d18 100644
--- a/pkgs/by-name/li/libptytty/package.nix
+++ b/pkgs/by-name/li/libptytty/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "2.0";
 
   src = fetchurl {
-    url = "http://dist.schmorp.de/libptytty/${pname}-${version}.tar.gz";
-    sha256 = "1xrikmrsdkxhdy9ggc0ci6kg5b1hn3bz44ag1mk5k1zjmlxfscw0";
+    url = "https://dist.schmorp.de/libptytty/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/li/libroxml/package.nix b/pkgs/by-name/li/libroxml/package.nix
index 68ba8f05c767..124efd03c46b 100644
--- a/pkgs/by-name/li/libroxml/package.nix
+++ b/pkgs/by-name/li/libroxml/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.3.0";
 
   src = fetchurl {
-    url = "http://download.libroxml.net/pool/v2.x/libroxml-${version}.tar.gz";
-    sha256 = "0y0vc9n4rfbimjp28nx4kdfzz08j5xymh5xjy84l9fhfac5z5a0x";
+    url = "https://download.libroxml.net/pool/v2.x/libroxml-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 95819e42330e..7af3548b4a8f 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
   version = "1.3.6";
 
   src = fetchurl {
-    url = "http://git.linux-nfs.org/?p=steved/libtirpc.git;a=snapshot;h=refs/tags/libtirpc-${
+    url = "https://git.linux-nfs.org/?p=steved/libtirpc.git;a=snapshot;h=refs/tags/libtirpc-${
       lib.replaceStrings [ "." ] [ "-" ] version
     };sf=tgz";
-    hash = "sha256-pTUfqnfHOQKCV0svKF/lo4hq1GlD/+YFjXP2CNygx9I=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     name = "${pname}-${version}.tar.gz";
   };
 
diff --git a/pkgs/by-name/li/libutempter/package.nix b/pkgs/by-name/li/libutempter/package.nix
index 6506d1007642..3f236b9afe32 100644
--- a/pkgs/by-name/li/libutempter/package.nix
+++ b/pkgs/by-name/li/libutempter/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.2.1";
 
   src = fetchurl {
-    url = "http://ftp.altlinux.org/pub/people/ldv/utempter/libutempter-${version}.tar.gz";
-    sha256 = "sha256-ln/vNy85HeUBhDrYdXDGz12r2WUfAPF4MJD7wSsqNMs=";
+    url = "https://ftp.altlinux.org/pub/people/ldv/utempter/libutempter-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ glib ];
diff --git a/pkgs/by-name/li/libzmf/package.nix b/pkgs/by-name/li/libzmf/package.nix
index 0d7071ec8059..bab4a6ff9cd2 100644
--- a/pkgs/by-name/li/libzmf/package.nix
+++ b/pkgs/by-name/li/libzmf/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "0.0.2";
 
   src = fetchurl {
-    url = "http://dev-www.libreoffice.org/src/libzmf/${pname}-${version}.tar.xz";
-    sha256 = "08mg5kmkjrmqrd8j5rkzw9vdqlvibhb1ynp6bmfxnzq5rcq1l197";
+    url = "https://dev-www.libreoffice.org/src/libzmf/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/lk/lkproof/package.nix b/pkgs/by-name/lk/lkproof/package.nix
index 88b70bb29d6b..4dfa1cf48891 100644
--- a/pkgs/by-name/lk/lkproof/package.nix
+++ b/pkgs/by-name/lk/lkproof/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation {
   version = "3.1";
 
   src = fetchurl {
-    url = "http://mirror.ctan.org/macros/latex/contrib/lkproof.zip";
-    sha256 = "1qjkjhpc4rm62qxn18r83zdlwnj1wvnkcpdiqlv7w4bakh0gvjly";
+    url = "https://mirror.ctan.org/macros/latex/contrib/lkproof.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/lp/lpcnet/package.nix b/pkgs/by-name/lp/lpcnet/package.nix
index 75865e7abb69..4aef70dbec45 100644
--- a/pkgs/by-name/lp/lpcnet/package.nix
+++ b/pkgs/by-name/lp/lpcnet/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     # Prebuilt neural network model that is needed during the build - can be overwritten
     nnmodel = fetchurl {
-      url = "http://rowetel.com/downloads/deep/lpcnet_191005_v1.0.tgz";
-      hash = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
+      url = "https://rowetel.com/downloads/deep/lpcnet_191005_v1.0.tgz";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
   };
 
diff --git a/pkgs/by-name/lr/lrs/package.nix b/pkgs/by-name/lr/lrs/package.nix
index 51f51296f9f5..678457695942 100644
--- a/pkgs/by-name/lr/lrs/package.nix
+++ b/pkgs/by-name/lr/lrs/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation {
   version = "7.3";
 
   src = fetchurl {
-    url = "http://cgm.cs.mcgill.ca/~avis/C/lrslib/archive/lrslib-073.tar.gz";
-    sha256 = "sha256-xJpOvYVhg0c9HVpieF/N/hBX1dZx1LlvOhJQ6xr+ToM=";
+    url = "https://cgm.cs.mcgill.ca/~avis/C/lrslib/archive/lrslib-073.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ gmp ];
diff --git a/pkgs/by-name/ls/lsscsi/package.nix b/pkgs/by-name/ls/lsscsi/package.nix
index e3fa8ebe2e64..cd07762d1efb 100644
--- a/pkgs/by-name/ls/lsscsi/package.nix
+++ b/pkgs/by-name/ls/lsscsi/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.32";
 
   src = fetchurl {
-    url = "http://sg.danny.cz/scsi/lsscsi-${version}.tgz";
-    sha256 = "sha256-CoAOnpTcoqtwLWXXJ3eujK4Hjj100Ly+1kughJ6AKaE=";
+    url = "https://sg.danny.cz/scsi/lsscsi-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/lt/ltl2ba/package.nix b/pkgs/by-name/lt/ltl2ba/package.nix
index 2e7311b3d30f..3c0c8274e23b 100644
--- a/pkgs/by-name/lt/ltl2ba/package.nix
+++ b/pkgs/by-name/lt/ltl2ba/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.3";
 
   src = fetchurl {
-    url = "http://www.lsv.ens-cachan.fr/~gastin/ltl2ba/${pname}-${version}.tar.gz";
-    sha256 = "1bz9gjpvby4mnvny0nmxgd81rim26mqlcnjlznnxxk99575pfa4i";
+    url = "https://www.lsv.ens-cachan.fr/~gastin/ltl2ba/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/by-name/lw/lwm/package.nix b/pkgs/by-name/lw/lwm/package.nix
index 4e0b71f5cfaf..09a7549300a5 100644
--- a/pkgs/by-name/lw/lwm/package.nix
+++ b/pkgs/by-name/lw/lwm/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   version = "1.2.4";
 
   src = fetchurl {
-    url = "http://www.jfc.org.uk/files/lwm/${pname}-${version}.tar.gz";
-    sha256 = "1bcdr173f0gl61fyl43p3gr145angci7lvjqb8rl00y9f9amvh3y";
+    url = "https://www.jfc.org.uk/files/lwm/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ imake ];
diff --git a/pkgs/by-name/ma/macopix/package.nix b/pkgs/by-name/ma/macopix/package.nix
index 9893cd314807..06dec5fceb2d 100644
--- a/pkgs/by-name/ma/macopix/package.nix
+++ b/pkgs/by-name/ma/macopix/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   # GitHub does not contain tags
   # https://github.com/chimari/MaCoPiX/issues/6
   src = fetchurl {
-    url = "http://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.gz";
-    hash = "sha256-1AjqdPPCc9UQWqLdWlA+Va+MmvKL8dAIfJURPifN7RI=";
+    url = "https://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/ma/maelstrom/package.nix b/pkgs/by-name/ma/maelstrom/package.nix
index 339242a44c00..bc476d95a915 100644
--- a/pkgs/by-name/ma/maelstrom/package.nix
+++ b/pkgs/by-name/ma/maelstrom/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.0.7";
 
   src = fetchurl {
-    url = "http://www.libsdl.org/projects/Maelstrom/src/Maelstrom-${finalAttrs.version}.tar.gz";
-    sha256 = "0dm0m5wd7amrsa8wnrblkv34sq4v4lglc2wfx8klfkdhyhi06s4k";
+    url = "https://www.libsdl.org/projects/Maelstrom/src/Maelstrom-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mb/mbuffer/package.nix b/pkgs/by-name/mb/mbuffer/package.nix
index c5af0a7ac44c..1554f6f14d21 100644
--- a/pkgs/by-name/mb/mbuffer/package.nix
+++ b/pkgs/by-name/mb/mbuffer/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "http://www.maier-komor.de/software/mbuffer/mbuffer-${finalAttrs.version}.tgz";
-    sha256 = "sha256-qFPvcg1fw+9HwXiPlldHe3bXCrDJuKfZbpleMeNTa78=";
+    url = "https://www.maier-komor.de/software/mbuffer/mbuffer-${finalAttrs.version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/me/memtester/package.nix b/pkgs/by-name/me/memtester/package.nix
index d6780e943fe7..1f8a4fc26dde 100644
--- a/pkgs/by-name/me/memtester/package.nix
+++ b/pkgs/by-name/me/memtester/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   '';
 
   src = fetchurl {
-    url = "http://pyropus.ca/software/memtester/old-versions/memtester-${version}.tar.gz";
-    sha256 = "sha256-5CfeZj970i0evuivElBqhSwBC9T8vKHg5rApctKYtbs=";
+    url = "https://pyropus.ca/software/memtester/old-versions/memtester-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installFlags = [ "INSTALLPATH=$(out)" ];
diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
index f18bec338f8a..51b44cb0d84a 100644
--- a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "1.4.0-0";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
-    sha256 = "1bl9r8mmj4vnanwpfjqgq3c9lf2v46wp5k6r2n9iqprf7ldd1kb2";
+    url = "https://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
index bcdb8a2ce67b..0fcbd6b339a9 100644
--- a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   version = "1.3.0-0";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf103241/${pname}-${version}.i386.deb";
-    sha256 = "0x8zd4b1psmw1znp2ibncs37xm5mljcy9yza2rx8jm8lp0a3l85v";
+    url = "https://download.brother.com/welcome/dlf103241/${pname}-${version}.i386.deb";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mi/mimetic/package.nix b/pkgs/by-name/mi/mimetic/package.nix
index 38a843b809e5..b4fabdd8b079 100644
--- a/pkgs/by-name/mi/mimetic/package.nix
+++ b/pkgs/by-name/mi/mimetic/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "0.9.8";
 
   src = fetchurl {
-    url = "http://www.codesink.org/download/${pname}-${version}.tar.gz";
-    sha256 = "003715lvj4nx23arn1s9ss6hgc2yblkwfy5h94li6pjz2a6xc1rs";
+    url = "https://www.codesink.org/download/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ cutee ];
diff --git a/pkgs/by-name/mo/molotov/package.nix b/pkgs/by-name/mo/molotov/package.nix
index 2ab6c0769b8e..d8de00051bad 100644
--- a/pkgs/by-name/mo/molotov/package.nix
+++ b/pkgs/by-name/mo/molotov/package.nix
@@ -8,8 +8,8 @@ let
   pname = "molotov";
   version = "4.4.0";
   src = fetchurl {
-    url = "http://desktop-auto-upgrade.molotov.tv/linux/${version}/molotov.AppImage";
-    sha256 = "sha256-l4Il6i8uXSeJqH3ITC8ZUpKXPQb0qcW7SpKx1R46XDc=";
+    url = "https://desktop-auto-upgrade.molotov.tv/linux/${version}/molotov.AppImage";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
diff --git a/pkgs/by-name/mo/moon-buggy/package.nix b/pkgs/by-name/mo/moon-buggy/package.nix
index 96642b26bc12..a89ab4526df4 100644
--- a/pkgs/by-name/mo/moon-buggy/package.nix
+++ b/pkgs/by-name/mo/moon-buggy/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://m.seehuhn.de/programs/moon-buggy-${version}.tar.gz";
-    sha256 = "0gyjwlpx0sd728dwwi7pwks4zfdy9rm1w1xbhwg6zip4r9nc2b9m";
+    url = "https://m.seehuhn.de/programs/moon-buggy-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ms/msr/package.nix b/pkgs/by-name/ms/msr/package.nix
index 3ff8529f6184..ce55010cbc7c 100644
--- a/pkgs/by-name/ms/msr/package.nix
+++ b/pkgs/by-name/ms/msr/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     name = "${pname}-${version}";
-    url = "http://www.etallen.com/msr/${pname}-${version}.src.tar.gz";
-    hash = "sha256-e01qYWbOALkXp5NpexuVodMxA3EBySejJ6ZBpZjyT+E=";
+    url = "https://www.etallen.com/msr/${pname}-${version}.src.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index ad216bfa8121..d5d7998e441f 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -13,13 +13,13 @@ let
   };
   queue_h = fetchurl {
     name = "sys-queue.h";
-    url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-queue.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-    sha256 = "12qm82id7zys92a1qh2l1qf2wqgq6jr4qlbjmqyfffz3s3nhfd61";
+    url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-queue.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   tree_h = fetchurl {
     name = "sys-tree.h";
-    url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-tree.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-    sha256 = "14igk6k00bnpfw660qhswagyhvr0gfqg4q55dxvaaq7ikfkrir71";
+    url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-tree.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   stack_chk_fail_local_c = fetchurl {
diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
index c70fa731d003..5ae17d17bf98 100644
--- a/pkgs/by-name/mv/mvapich/package.nix
+++ b/pkgs/by-name/mv/mvapich/package.nix
@@ -36,8 +36,8 @@ stdenv.mkDerivation rec {
   version = "2.3.7";
 
   src = fetchurl {
-    url = "http://mvapich.cse.ohio-state.edu/download/mvapich/mv2/mvapich2-${version}.tar.gz";
-    sha256 = "sha256-w5pEkvS+UN9hAHhXSLoolOI85FCpQSgYHVFtpXV3Ua4=";
+    url = "https://mvapich.cse.ohio-state.edu/download/mvapich/mv2/mvapich2-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/my/mystem/package.nix b/pkgs/by-name/my/mystem/package.nix
index cd7e9bd1ad2b..ad60d0ede5b7 100644
--- a/pkgs/by-name/my/mystem/package.nix
+++ b/pkgs/by-name/my/mystem/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "3.1";
 
   src = fetchurl {
-    url = "http://download.cdn.yandex.net/mystem/${pname}-${version}-linux-64bit.tar.gz";
-    sha256 = "0qha7jvkdmil3jiwrpsfhkqsbkqn9dzgx3ayxwjdmv73ikmg95j6";
+    url = "https://download.cdn.yandex.net/mystem/${pname}-${version}-linux-64bit.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildCommand = ''
diff --git a/pkgs/by-name/n2/n2048/package.nix b/pkgs/by-name/n2/n2048/package.nix
index e28b685d9f52..6699743866a3 100644
--- a/pkgs/by-name/n2/n2048/package.nix
+++ b/pkgs/by-name/n2/n2048/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1";
 
   src = fetchurl {
-    url = "http://www.dettus.net/n2048/n2048_v${finalAttrs.version}.tar.gz";
-    hash = "sha256-c4bHWmdQuwyRXIm/sqw3p71pMv6VLAzIuUTaDHIWn6A=";
+    url = "https://www.dettus.net/n2048/n2048_v${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   env = {
diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index 3e5af2873cff..0d078227a815 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -10,27 +10,27 @@ stdenv.mkDerivation {
 
   srcs = [
     (fetchurl {
-      url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesNastaleeq/Nafees_Nastaleeq_v1.02.zip";
-      sha256 = "1h1k5d74pg2gs782910v7i9rz2633wdacy34ds7ybxbpjiz6pqix";
+      url = "https://www.cle.org.pk/Downloads/localization/fonts/NafeesNastaleeq/Nafees_Nastaleeq_v1.02.zip";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
 
     (fetchurl {
-      url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesRiqa/Nafees_Riqa_v1.0.zip";
-      sha256 = "1liismsyaj69y40vs9a9db4l95n25n8vnjnx7sbk70nxppwngd8i";
+      url = "https://www.cle.org.pk/Downloads/localization/fonts/NafeesRiqa/Nafees_Riqa_v1.0.zip";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
 
     (fetchurl {
-      url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesNaskh/Nafees_Naskh_v2.01.zip";
-      sha256 = "1qbbj6w6bvrlymv7z6ld609yhp0l2f27z14180w5n8kzzl720vly";
+      url = "https://www.cle.org.pk/Downloads/localization/fonts/NafeesNaskh/Nafees_Naskh_v2.01.zip";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
 
     (fetchurl {
-      url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesTahreerNaskh/Nafees_Tahreer_Naskh_v1.0.zip";
-      sha256 = "006l87drbi4zh52kpvn8wl9wbwm9srfn406rzsnf4gv0spzhqrxl";
+      url = "https://www.cle.org.pk/Downloads/localization/fonts/NafeesTahreerNaskh/Nafees_Tahreer_Naskh_v1.0.zip";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchurl {
-      url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesPakistaniNaskh/Nafees_Pakistani_Naskh_v2.01.zip";
-      sha256 = "1i5ip60gq1cgc9fc96kvlahdpia8dxdgcisglvbm2d212bz0s5nb";
+      url = "https://www.cle.org.pk/Downloads/localization/fonts/NafeesPakistaniNaskh/Nafees_Pakistani_Naskh_v2.01.zip";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
   ];
 
diff --git a/pkgs/by-name/nb/nbench/package.nix b/pkgs/by-name/nb/nbench/package.nix
index abb8c5a3747e..e03dafebc77f 100644
--- a/pkgs/by-name/nb/nbench/package.nix
+++ b/pkgs/by-name/nb/nbench/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.2.3";
 
   src = fetchurl {
-    url = "http://www.math.utah.edu/~mayer/linux/nbench-byte-${version}.tar.gz";
-    sha256 = "1b01j7nmm3wd92ngvsmn2sbw43sl9fpx4xxmkrink68fz1rx0gbj";
+    url = "https://www.math.utah.edu/~mayer/linux/nbench-byte-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   prePatch =
diff --git a/pkgs/by-name/nl/nload/package.nix b/pkgs/by-name/nl/nload/package.nix
index 37363d7cbbe9..82554dd17516 100644
--- a/pkgs/by-name/nl/nload/package.nix
+++ b/pkgs/by-name/nl/nload/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   pname = "nload";
 
   src = fetchurl {
-    url = "http://www.roland-riegel.de/nload/${pname}-${version}.tar.gz";
-    sha256 = "1rb9skch2kgqzigf19x8bzk211jdfjfdkrcvaqyj89jy2pkm3h61";
+    url = "https://www.roland-riegel.de/nload/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ns/nsf-ordlista/package.nix b/pkgs/by-name/ns/nsf-ordlista/package.nix
index 8972d1317821..113a2f86681a 100644
--- a/pkgs/by-name/ns/nsf-ordlista/package.nix
+++ b/pkgs/by-name/ns/nsf-ordlista/package.nix
@@ -7,8 +7,8 @@ stdenvNoCC.mkDerivation {
   pname = "nsf-ordlista";
   version = "unstable-2023-08-20";
   src = fetchzip {
-    url = "http://www2.scrabbleforbundet.no/wp-content/uploads/2023/08/nsf2023.zip";
-    hash = "sha256-bcVqZ2yPHurl6sRNgeLNAyyR8WR9ewmtn85Xuw/rZ3s=";
+    url = "https://www2.scrabbleforbundet.no/wp-content/uploads/2023/08/nsf2023.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/nt/ntl/package.nix b/pkgs/by-name/nt/ntl/package.nix
index 1eff2a017640..c7c81058301d 100644
--- a/pkgs/by-name/nt/ntl/package.nix
+++ b/pkgs/by-name/nt/ntl/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "11.5.1";
 
   src = fetchurl {
-    url = "http://www.shoup.net/ntl/ntl-${version}.tar.gz";
-    sha256 = "sha256-IQ0GwxMGy8bq9oFEU8Vsd22djo3zbXTrMG9qUj0caoo=";
+    url = "https://www.shoup.net/ntl/ntl-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/nu/nuttcp/package.nix b/pkgs/by-name/nu/nuttcp/package.nix
index c5e700a39a58..9e21b87c3f7b 100644
--- a/pkgs/by-name/nu/nuttcp/package.nix
+++ b/pkgs/by-name/nu/nuttcp/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "8.2.2";
 
   src = fetchurl {
-    url = "http://nuttcp.net/nuttcp/nuttcp-${version}.tar.bz2";
-    sha256 = "sha256-fq16ieeqoFnSDjQELFihmMKYHK1ylVDROI3fyQNtOYM=";
+    url = "https://nuttcp.net/nuttcp/nuttcp-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 8153c5cec67b..1dd32817f317 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -19,8 +19,8 @@ let
         pname = "lsqlite3";
         version = "0.9.6-1";
         src = fetchzip {
-          url = "http://lua.sqlite.org/home/zip/lsqlite3_v096.zip";
-          hash = "sha256-Mq409A3X9/OS7IPI/KlULR6ZihqnYKk/mS/W/2yrGBg=";
+          url = "https://lua.sqlite.org/home/zip/lsqlite3_v096.zip";
+          hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
         };
         buildInputs = [ sqlite.dev ];
       })
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 306cdd851948..aac2dfadbebe 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -52,13 +52,13 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://openbox.org/dist/openbox/${pname}-${version}.tar.gz";
-    sha256 = "1xvyvqxlhy08n61rjkckmrzah2si1i7nmc7s8h07riqq01vc0jlb";
+    url = "https://openbox.org/dist/openbox/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   setlayoutSrc = fetchurl {
-    url = "http://openbox.org/dist/tools/setlayout.c";
-    sha256 = "1ci9lq4qqhl31yz1jwwjiawah0f7x0vx44ap8baw7r6rdi00pyiv";
+    url = "https://openbox.org/dist/tools/setlayout.c";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index 267bcc1cfa0d..3c7d3c34b360 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -34,8 +34,8 @@
 
 let
   soundtrack_src = fetchurl {
-    url = "http://www.openclonk.org/download/Music.ocg";
-    hash = "sha256-Mye6pl1eSgEQ/vOLfDsdHDjp2ljb3euGKBr7s36+2W4=";
+    url = "https://www.openclonk.org/download/Music.ocg";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 6b885033d2e0..3b5fa11608e3 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.8.1";
 
   src = fetchurl {
-    url = "http://www.opencsg.org/OpenCSG-${finalAttrs.version}.tar.gz";
-    hash = "sha256-r8wASontO8R4qeS6ObIPPVibJOI+J1tzg/kaWQ1NV8U=";
+    url = "https://www.opencsg.org/OpenCSG-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./opencsgexample.patch ];
diff --git a/pkgs/by-name/op/openfst/package.nix b/pkgs/by-name/op/openfst/package.nix
index cd7df6534b05..ba7e4bc8e428 100644
--- a/pkgs/by-name/op/openfst/package.nix
+++ b/pkgs/by-name/op/openfst/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "1.8.4";
 
   src = fetchurl {
-    url = "http://www.openfst.org/twiki/pub/FST/FstDownload/${pname}-${version}.tar.gz";
-    hash = "sha256-qOu7bz2S0H5nFQBYdHJRjPyHy3m5plSlqKuy0OspgBY=";
+    url = "https://www.openfst.org/twiki/pub/FST/FstDownload/${pname}-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   configureFlags = [
diff --git a/pkgs/by-name/op/opengrm-ngram/package.nix b/pkgs/by-name/op/opengrm-ngram/package.nix
index c2ee06353a33..9a4f7b712a52 100644
--- a/pkgs/by-name/op/opengrm-ngram/package.nix
+++ b/pkgs/by-name/op/opengrm-ngram/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "1.3.16";
 
   src = fetchurl {
-    url = "http://www.openfst.org/twiki/pub/GRM/NGramDownload/ngram-${version}.tar.gz";
-    hash = "sha256-pcwP0VVW8H+0Y2Fsmh4WaH4whPPJlE3WyBI4VJfsES4=";
+    url = "https://www.openfst.org/twiki/pub/GRM/NGramDownload/ngram-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
index d10a43cfa4f8..b9c49258af9e 100644
--- a/pkgs/by-name/op/opusfile/package.nix
+++ b/pkgs/by-name/op/opusfile/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   pname = "opusfile";
   version = "0.12";
   src = fetchurl {
-    url = "http://downloads.xiph.org/releases/opus/opusfile-${version}.tar.gz";
-    sha256 = "02smwc5ah8nb3a67mnkjzqmrzk43j356hgj2a97s9midq40qd38i";
+    url = "https://downloads.xiph.org/releases/opus/opusfile-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/ot/otf2/package.nix b/pkgs/by-name/ot/otf2/package.nix
index 12593de5b110..070541c973ac 100644
--- a/pkgs/by-name/ot/otf2/package.nix
+++ b/pkgs/by-name/ot/otf2/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "http://perftools.pages.jsc.fz-juelich.de/cicd/otf2/tags/otf2-${finalAttrs.version}/otf2-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Wk4BOlGsTteU/jXFW3AM1yA0b9p/M+yEx2uGpfuICm4=";
+    url = "https://perftools.pages.jsc.fz-juelich.de/cicd/otf2/tags/otf2-${finalAttrs.version}/otf2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/p0/p0f/package.nix b/pkgs/by-name/p0/p0f/package.nix
index 5db7d66cf16d..22f8381e1c76 100644
--- a/pkgs/by-name/p0/p0f/package.nix
+++ b/pkgs/by-name/p0/p0f/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "3.09b";
 
   src = fetchurl {
-    url = "http://lcamtuf.coredump.cx/p0f3/releases/${pname}-${version}.tgz";
-    sha256 = "0zqfq3gdnha29ckvlqmyp36c0jhj7f69bhqqx31yb6vkirinhfsl";
+    url = "https://lcamtuf.coredump.cx/p0f3/releases/${pname}-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ libpcap ];
diff --git a/pkgs/by-name/pa/pam_tmpdir/package.nix b/pkgs/by-name/pa/pam_tmpdir/package.nix
index 083c4eda73cc..62705b635a64 100644
--- a/pkgs/by-name/pa/pam_tmpdir/package.nix
+++ b/pkgs/by-name/pa/pam_tmpdir/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "0.09";
 
   src = fetchurl {
-    url = "http://deb.debian.org/debian/pool/main/p/pam-tmpdir/pam-tmpdir_${version}.tar.gz";
-    hash = "sha256-MXa1CY6alD83E/Q+MJmsv8NaImWd0pPJKZd/7nbe4J8=";
+    url = "https://deb.debian.org/debian/pool/main/p/pam-tmpdir/pam-tmpdir_${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/pa/papi/package.nix b/pkgs/by-name/pa/papi/package.nix
index 3e07a1c5aeee..5568f4b13406 100644
--- a/pkgs/by-name/pa/papi/package.nix
+++ b/pkgs/by-name/pa/papi/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "papi";
 
   src = fetchurl {
-    url = "http://icl.utk.edu/projects/papi/downloads/papi-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-qb/4nM85kV1yngiuCgxqcc4Ou+mEEemi6zyDyNsK85w=";
+    url = "https://icl.utk.edu/projects/papi/downloads/papi-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   setSourceRoot = ''
diff --git a/pkgs/by-name/pa/pari-galdata/package.nix b/pkgs/by-name/pa/pari-galdata/package.nix
index d3ec40d1ce58..e49eadc81fa7 100644
--- a/pkgs/by-name/pa/pari-galdata/package.nix
+++ b/pkgs/by-name/pa/pari-galdata/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   pname = "pari-galdata";
 
   src = fetchurl {
-    url = "http://pari.math.u-bordeaux.fr/pub/pari/packages/galdata.tgz";
-    sha256 = "1pch6bk76f1i6cwwgm7hhxi5h71m52lqayp4mnyj0jmjk406bhdp";
+    url = "https://pari.math.u-bordeaux.fr/pub/pari/packages/galdata.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/pa/pari-seadata-small/package.nix b/pkgs/by-name/pa/pari-seadata-small/package.nix
index 80890dcb81f6..e97fac9c314e 100644
--- a/pkgs/by-name/pa/pari-seadata-small/package.nix
+++ b/pkgs/by-name/pa/pari-seadata-small/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   pname = "pari-seadata-small";
 
   src = fetchurl {
-    url = "http://pari.math.u-bordeaux.fr/pub/pari/packages/seadata-small.tgz";
-    sha256 = "13qafribxwkz8h3haa0cng7arz0kh7398br4y7vqs9ib8w9yjnxz";
+    url = "https://pari.math.u-bordeaux.fr/pub/pari/packages/seadata-small.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/pa/paup-cli/package.nix b/pkgs/by-name/pa/paup-cli/package.nix
index 006a65b7fb95..7c159799752d 100644
--- a/pkgs/by-name/pa/paup-cli/package.nix
+++ b/pkgs/by-name/pa/paup-cli/package.nix
@@ -13,8 +13,8 @@ stdenvNoCC.mkDerivation {
   version = "4.0a168";
 
   src = fetchurl {
-    url = "http://phylosolutions.com/paup-test/paup4a168_centos64.gz";
-    hash = "sha256-41dZswlrIQ05f1zJzId78DKmPf0QH1SfrexzvCAUxq8=";
+    url = "https://phylosolutions.com/paup-test/paup4a168_centos64.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   unpackPhase = ''
diff --git a/pkgs/by-name/pc/pcsc-scm-scl011/package.nix b/pkgs/by-name/pc/pcsc-scm-scl011/package.nix
index 3516a415b3b3..5c54426172fd 100644
--- a/pkgs/by-name/pc/pcsc-scm-scl011/package.nix
+++ b/pkgs/by-name/pc/pcsc-scm-scl011/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "2.09";
 
   src = fetchurl {
-    url = "http://files.identiv.com/products/smart-card-readers/contactless/scl010-011/Linux_Driver_Ver${version}.zip";
-    sha256 = "0ik26sxgqgsqplksl87z61vwmx51k7plaqmrkdid7xidgfhfxr42";
+    url = "https://files.identiv.com/products/smart-card-readers/contactless/scl010-011/Linux_Driver_Ver${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/pe/pecita/package.nix b/pkgs/by-name/pe/pecita/package.nix
index a084e5bc28a1..174ce7a3244a 100644
--- a/pkgs/by-name/pe/pecita/package.nix
+++ b/pkgs/by-name/pe/pecita/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation {
   version = "5.4";
 
   src = fetchurl {
-    url = "http://pecita.eu/b/Pecita.otf";
-    hash = "sha256-D9IZ+p4UFHUNt9me7D4vv0x6rMK9IaViKPliCEyX6t4=";
+    url = "https://pecita.eu/b/Pecita.otf";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/pe/perseus/package.nix b/pkgs/by-name/pe/perseus/package.nix
index 8e83890ea2f9..26a60aeddba5 100644
--- a/pkgs/by-name/pe/perseus/package.nix
+++ b/pkgs/by-name/pe/perseus/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation {
   hardeningDisable = [ "stackprotector" ];
 
   src = fetchurl {
-    url = "http://people.maths.ox.ac.uk/nanda/source/perseus_4_beta.zip";
-    sha256 = "sha256-cnkJEIC4tu+Ni7z0cKdjmLdS8QLe8iKpdA8uha2MeSU=";
+    url = "https://people.maths.ox.ac.uk/nanda/source/perseus_4_beta.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/ph/phrasendrescher/package.nix b/pkgs/by-name/ph/phrasendrescher/package.nix
index 8cb3d0cf91aa..2129410917b7 100644
--- a/pkgs/by-name/ph/phrasendrescher/package.nix
+++ b/pkgs/by-name/ph/phrasendrescher/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "1.2.2c";
 
   src = fetchurl {
-    url = "http://leidecker.info/projects/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "18vg6h294219v14x5zqm8ddmq5amxlbz7pw81lcmpz8v678kwyph";
+    url = "https://leidecker.info/projects/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/pi/pinpoint/package.nix b/pkgs/by-name/pi/pinpoint/package.nix
index a0afef7c6044..cf13be8fccdd 100644
--- a/pkgs/by-name/pi/pinpoint/package.nix
+++ b/pkgs/by-name/pi/pinpoint/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   pname = "pinpoint";
   version = "0.1.8";
   src = fetchurl {
-    url = "http://ftp.gnome.org/pub/GNOME/sources/pinpoint/0.1/${pname}-${version}.tar.xz";
-    sha256 = "1jp8chr9vjlpb5lybwp5cg6g90ak5jdzz9baiqkbg0anlg8ps82s";
+    url = "https://ftp.gnome.org/pub/GNOME/sources/pinpoint/0.1/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/po/pod2mdoc/package.nix b/pkgs/by-name/po/pod2mdoc/package.nix
index ffb849484a0e..51c438914c5d 100644
--- a/pkgs/by-name/po/pod2mdoc/package.nix
+++ b/pkgs/by-name/po/pod2mdoc/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.2";
 
   src = fetchurl {
-    url = "http://mdocml.bsd.lv/pod2mdoc/snapshots/pod2mdoc-${finalAttrs.version}.tgz";
-    hash = "sha256-dPH+MfYdyHauClcD7N1zwjw4EPdtt9uQGCUh9OomsPw=";
+    url = "https://mdocml.bsd.lv/pod2mdoc/snapshots/pod2mdoc-${finalAttrs.version}.tgz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # use compat_ohash instead of system ohash, which is BSD-specific
diff --git a/pkgs/by-name/po/polygraph/package.nix b/pkgs/by-name/po/polygraph/package.nix
index 9629cf098cc2..f0a5cbecb131 100644
--- a/pkgs/by-name/po/polygraph/package.nix
+++ b/pkgs/by-name/po/polygraph/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "4.13.0";
 
   src = fetchurl {
-    url = "http://www.web-polygraph.org/downloads/srcs/polygraph-${version}-src.tgz";
-    sha256 = "1rwzci3n7q33hw3spd79adnclzwgwlxcisc9szzjmcjqhbkcpj1a";
+    url = "https://www.web-polygraph.org/downloads/srcs/polygraph-${version}-src.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/po/popa3d/package.nix b/pkgs/by-name/po/popa3d/package.nix
index 637a34ef94e1..a519abbba037 100644
--- a/pkgs/by-name/po/popa3d/package.nix
+++ b/pkgs/by-name/po/popa3d/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.3";
 
   src = fetchurl {
-    url = "http://www.openwall.com/popa3d/popa3d-${finalAttrs.version}.tar.gz";
-    hash = "sha256-A7hT2vnyQm/RjUENM76C7zofCcFQ0spNIhRiTU5jiLw=";
+    url = "https://www.openwall.com/popa3d/popa3d-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/re/red/package.nix b/pkgs/by-name/re/red/package.nix
index 38b84f4f1699..5cf0f860c4f8 100644
--- a/pkgs/by-name/re/red/package.nix
+++ b/pkgs/by-name/re/red/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   };
 
   rebol = fetchurl {
-    url = "http://www.rebol.com/downloads/v278/rebol-core-278-4-2.tar.gz";
-    sha256 = "1c1v0pyhf3d8z98qc93a5zmx0bbl0qq5lr8mbkdgygqsq2bv2xbz";
+    url = "https://www.rebol.com/downloads/v278/rebol-core-278-4-2.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/re/remotebox/package.nix b/pkgs/by-name/re/remotebox/package.nix
index 68f3ae90709e..eab0502d2b7d 100644
--- a/pkgs/by-name/re/remotebox/package.nix
+++ b/pkgs/by-name/re/remotebox/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "3.6";
 
   src = fetchurl {
-    url = "http://remotebox.knobgoblin.org.uk/downloads/RemoteBox-${version}.tar.bz2";
-    sha256 = "sha256-e9qDNKdfLOOlml/8BHuSBIGNbh2eO5H4OmBuANtPXvs=";
+    url = "https://remotebox.knobgoblin.org.uk/downloads/RemoteBox-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = with perlPackages; [
diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
index 0a65dd4ae39e..770285ae883e 100644
--- a/pkgs/by-name/ro/rott/package.nix
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -29,8 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ]
     ++ lib.optional withSharewareData (fetchzip {
-      url = "http://icculus.org/rott/share/1rott13.zip";
-      hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
+      url = "https://icculus.org/rott/share/1rott13.zip";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       stripRoot = false;
     });
 
diff --git a/pkgs/by-name/rr/rrootage/package.nix b/pkgs/by-name/rr/rrootage/package.nix
index 7d0813df2e37..2501ca01fa34 100644
--- a/pkgs/by-name/rr/rrootage/package.nix
+++ b/pkgs/by-name/rr/rrootage/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation {
   pname = "rrootage";
   inherit version;
   src = fetchurl {
-    url = "http://downloads.sourceforge.net/rrootage/rRootage-${version}.tar.gz";
-    sha256 = "01zzg4ih3kmbhsn1p9zr7g8srv1d2dhrp8cdd86y9qq233idnkln";
+    url = "https://downloads.sourceforge.net/rrootage/rRootage-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
index d3ac271a2a62..2f2e5592a8f9 100644
--- a/pkgs/by-name/ru/runit/package.nix
+++ b/pkgs/by-name/ru/runit/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "2.2.0";
 
   src = fetchurl {
-    url = "http://smarden.org/runit/${pname}-${version}.tar.gz";
-    sha256 = "sha256-le9NKGi5eMcXn+R5AeXFeOEc8nPSkr1iCL06fMsCkpA=";
+    url = "https://smarden.org/runit/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/sa/safefile/package.nix b/pkgs/by-name/sa/safefile/package.nix
index 507f1bbcdd45..7abd5d725af3 100644
--- a/pkgs/by-name/sa/safefile/package.nix
+++ b/pkgs/by-name/sa/safefile/package.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   version = "1.0.5";
 
   src = fetchurl {
-    url = "http://research.cs.wisc.edu/mist/${pname}/releases/${pname}-${version}.tar.gz";
-    sha256 = "1y0gikds2nr8jk8smhrl617njk23ymmpxyjb2j1xbj0k82xspv78";
+    url = "https://research.cs.wisc.edu/mist/${pname}/releases/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 96c624ab3dc1..414aa19258d7 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -69,8 +69,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "saleae-logic-${version}-64bit.zip";
-    url = "http://downloads.saleae.com/logic/${version}/Logic%20${version}%20(64-bit).zip";
-    sha256 = "0lhair2vsg8sjvzicvfcjfmvy30q7i01xj4z02iqh7pgzpb025h8";
+    url = "https://downloads.saleae.com/logic/${version}/Logic%20${version}%20(64-bit).zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   desktopItem = makeDesktopItem {
diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
index e45dfa5cc1b9..6deeb2cbd96e 100644
--- a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
+++ b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.00.36";
 
   src = fetchurl {
-    sha256 = "1a7ngd03x0bkdl7pszy5zqqic0plxvdxqm5w7klr6hbdskx1lir9";
-    url = "http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    url = "https://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/sc/scheherazade/package.nix b/pkgs/by-name/sc/scheherazade/package.nix
index 9c40b1a2d3e5..be7584770b2f 100644
--- a/pkgs/by-name/sc/scheherazade/package.nix
+++ b/pkgs/by-name/sc/scheherazade/package.nix
@@ -21,8 +21,8 @@ stdenvNoCC.mkDerivation rec {
   inherit pname version;
 
   src = fetchzip {
-    url = "http://software.sil.org/downloads/r/scheherazade/Scheherazade${lib.optionalString new "New"}-${version}.zip";
-    inherit hash;
+    url = "https://software.sil.org/downloads/r/scheherazade/Scheherazade${lib.optionalString new "New"}-${version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index 814e10a603eb..dc34213c53ac 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.4";
 
   src = fetchurl {
-    url = "http://www.ferzkopp.net/Software/SDL2_gfx/SDL2_gfx-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Y+DgGt3tyd8vhbk6JI8G6KBK/6AUqDXC6jS/405XYmI=";
+    url = "https://www.ferzkopp.net/Software/SDL2_gfx/SDL2_gfx-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index e0fd4a8db33f..5001f1078091 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
   # breaks autoconf in a bunch of packages, it's better to cherry-pick patches as needed
   src = fetchurl {
-    url = "http://www.libsdl.org/projects/SDL_mixer/release/SDL_mixer-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FkQwgnmpdXmQSeSCavLPx4fK0quxGqFFYuQCUh+GmSo=";
+    url = "https://www.libsdl.org/projects/SDL_mixer/release/SDL_mixer-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/sd/sdparm/package.nix b/pkgs/by-name/sd/sdparm/package.nix
index e6908ff96fad..a1d8f9a753a5 100644
--- a/pkgs/by-name/sd/sdparm/package.nix
+++ b/pkgs/by-name/sd/sdparm/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.12";
 
   src = fetchurl {
-    url = "http://sg.danny.cz/sg/p/${pname}-${version}.tar.xz";
-    sha256 = "sha256-xMnvr9vrZi4vlxJwfsSQkyvU0BC7ESmueplSZUburb4=";
+    url = "https://sg.danny.cz/sg/p/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/se/selenium-server-standalone/package.nix b/pkgs/by-name/se/selenium-server-standalone/package.nix
index 9c8ff8ecbc67..f3cabe55ac1e 100644
--- a/pkgs/by-name/se/selenium-server-standalone/package.nix
+++ b/pkgs/by-name/se/selenium-server-standalone/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   version = "${minorVersion}.${patchVersion}";
 
   src = fetchurl {
-    url = "http://selenium-release.storage.googleapis.com/${minorVersion}/selenium-server-standalone-${version}.jar";
-    sha256 = "1jzkx0ahsb27zzzfvjqv660x9fz2pbcddgmhdzdmasxns5vipxxc";
+    url = "https://selenium-release.storage.googleapis.com/${minorVersion}/selenium-server-standalone-${version}.jar";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/se/serviio/package.nix b/pkgs/by-name/se/serviio/package.nix
index 122eb602072b..1dd72a6a4ade 100644
--- a/pkgs/by-name/se/serviio/package.nix
+++ b/pkgs/by-name/se/serviio/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.4";
 
   src = fetchurl {
-    url = "http://download.serviio.org/releases/${pname}-${version}-linux.tar.gz";
-    sha256 = "sha256-ssi2fKbAMizr5eLAMng+G25ui3v98zCNWzMg7uLgGas=";
+    url = "https://download.serviio.org/releases/${pname}-${version}-linux.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index c45f19b4d2db..6e91f2560754 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "4.1.7";
 
   src = fetchurl {
-    url = "http://download.joedog.org/siege/${pname}-${version}.tar.gz";
-    hash = "sha256-7BQM7dFZl5OD1g2+h6AVHCwSraeHkQlaj6hK5jW5MCY=";
+    url = "https://download.joedog.org/siege/${pname}-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/si/sienna/package.nix b/pkgs/by-name/si/sienna/package.nix
index e1a5a39f12ff..b6c317c0d343 100644
--- a/pkgs/by-name/si/sienna/package.nix
+++ b/pkgs/by-name/si/sienna/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   };
 
   icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/sienna.png";
-    sha256 = "12q2rhk39dmb6ir50zafn8dylaad5gns8z3y21mfjabc5l5g02nn";
+    url = "https://tangramgames.dk/img/thumb/sienna.png";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   desktopItems = [
diff --git a/pkgs/by-name/si/sixpair/package.nix b/pkgs/by-name/si/sixpair/package.nix
index 267d1ddba501..a7a2c044653c 100644
--- a/pkgs/by-name/si/sixpair/package.nix
+++ b/pkgs/by-name/si/sixpair/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   version = "unstable-2007-04-18";
 
   src = fetchurl {
-    url = "http://www.pabr.org/sixlinux/sixpair.c";
-    sha256 = "1b0a3k7gs544cbji7n29jxlrsscwfx6s1r2sgwdl6hmkc1l9gagr";
+    url = "https://www.pabr.org/sixlinux/sixpair.c";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # hcitool is deprecated
diff --git a/pkgs/by-name/sm/smack/package.nix b/pkgs/by-name/sm/smack/package.nix
index 08c66c2a15d9..6a4591f22427 100644
--- a/pkgs/by-name/sm/smack/package.nix
+++ b/pkgs/by-name/sm/smack/package.nix
@@ -9,10 +9,10 @@ stdenv.mkDerivation rec {
   version = "4.1.9";
 
   src = fetchurl {
-    url = "http://www.igniterealtime.org/downloadServlet?filename=smack/smack_${
+    url = "https://www.igniterealtime.org/downloadServlet?filename=smack/smack_${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.tar.gz";
-    sha256 = "009x0qcxd4dkvwcjz2nla470pwbabwvg37wc21pslpw42ldi0bzp";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/sn/snipes/package.nix b/pkgs/by-name/sn/snipes/package.nix
index 6b927ac17e24..82b3a99bc06c 100644
--- a/pkgs/by-name/sn/snipes/package.nix
+++ b/pkgs/by-name/sn/snipes/package.nix
@@ -9,8 +9,8 @@
 
 let
   font = fetchurl {
-    url = "http://kingbird.myphotos.cc/ee22d44076adb8a34d8e20df4be3730a/SnipesConsole.ttf";
-    sha256 = "06n8gq18js0bv4svx84ljzhs9zmi81wy0zqcqj3b4g0rsrkr20a7";
+    url = "https://kingbird.myphotos.cc/ee22d44076adb8a34d8e20df4be3730a/SnipesConsole.ttf";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
 in
diff --git a/pkgs/by-name/sn/snmpcheck/package.nix b/pkgs/by-name/sn/snmpcheck/package.nix
index c02787b68f0f..b3ca7652a7be 100644
--- a/pkgs/by-name/sn/snmpcheck/package.nix
+++ b/pkgs/by-name/sn/snmpcheck/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   pname = "snmpcheck";
   version = "1.9";
   src = fetchurl {
-    url = "http://www.nothink.org/codes/snmpcheck/snmpcheck-${version}.rb";
-    sha256 = "sha256-9xkLqbgxU1uykx+M9QsbPAH8OI/Cqn9uw6ALe23Lbq0=";
+    url = "https://www.nothink.org/codes/snmpcheck/snmpcheck-${version}.rb";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     executable = true;
   };
 
diff --git a/pkgs/by-name/sp/sphinxsearch/package.nix b/pkgs/by-name/sp/sphinxsearch/package.nix
index 6b60200ec4a1..c74b0c3652dd 100644
--- a/pkgs/by-name/sp/sphinxsearch/package.nix
+++ b/pkgs/by-name/sp/sphinxsearch/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   version = "2.2.11";
 
   src = fetchurl {
-    url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
-    sha256 = "1aa1mh32y019j8s3sjzn4vwi0xn83dwgl685jnbgh51k16gh6qk6";
+    url = "https://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/sp/spooles/package.nix b/pkgs/by-name/sp/spooles/package.nix
index 63fe320d1c47..096b8fab3ee1 100644
--- a/pkgs/by-name/sp/spooles/package.nix
+++ b/pkgs/by-name/sp/spooles/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "2.2";
 
   src = fetchurl {
-    url = "http://www.netlib.org/linalg/spooles/spooles.${version}.tgz";
-    sha256 = "1pf5z3vvwd8smbpibyabprdvcmax0grzvx2y0liy98c7x6h5jid8";
+    url = "https://www.netlib.org/linalg/spooles/spooles.${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/st/stacks/package.nix b/pkgs/by-name/st/stacks/package.nix
index bdc5e929bb11..0d38007e670f 100644
--- a/pkgs/by-name/st/stacks/package.nix
+++ b/pkgs/by-name/st/stacks/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "stacks";
   version = "2.68";
   src = fetchurl {
-    url = "http://catchenlab.life.illinois.edu/stacks/source/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ncUeo1bWDrRVewstGohUqvrkkq7Yf5dOAknMCapedlA=";
+    url = "https://catchenlab.life.illinois.edu/stacks/source/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ zlib ];
diff --git a/pkgs/by-name/st/stone/package.nix b/pkgs/by-name/st/stone/package.nix
index d93eaebf3c75..45b7974b7420 100644
--- a/pkgs/by-name/st/stone/package.nix
+++ b/pkgs/by-name/st/stone/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "2.4";
 
   src = fetchurl {
-    url = "http://www.gcd.org/sengoku/stone/stone-${version}.tar.gz";
-    hash = "sha256-1dwa9uxdpQPypAs98/4ZqPv5085pa49G9NU9KsjY628=";
+    url = "https://www.gcd.org/sengoku/stone/stone-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ openssl ];
diff --git a/pkgs/by-name/sw/swfmill/package.nix b/pkgs/by-name/sw/swfmill/package.nix
index 3beae68dfefb..06bf85af297e 100644
--- a/pkgs/by-name/sw/swfmill/package.nix
+++ b/pkgs/by-name/sw/swfmill/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   version = "0.3.6";
 
   src = fetchurl {
-    url = "http://swfmill.org/releases/swfmill-${version}.tar.gz";
-    sha256 = "sha256-2yT2OWOVf67AK7FLi2HNr3CWd0+M/eudNXPi4ZIxVI4=";
+    url = "https://swfmill.org/releases/swfmill-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index dc9dc93e167a..39d2d3d14eb2 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "4.0.3";
 
   src = fetchurl {
-    url = "http://swift.im/git/swift/snapshot/swift-${version}.tar.bz2";
-    hash = "sha256-aj+T6AevtR8birbsj+83nfzFC6cf72q+7nwSM0jaZrA=";
+    url = "https://swift.im/git/swift/snapshot/swift-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/sy/sysklogd/package.nix b/pkgs/by-name/sy/sysklogd/package.nix
index b5608c51e378..3d3bf2b9a753 100644
--- a/pkgs/by-name/sy/sysklogd/package.nix
+++ b/pkgs/by-name/sy/sysklogd/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "1.5.1";
 
   src = fetchurl {
-    url = "http://www.infodrom.org/projects/sysklogd/download/sysklogd-${version}.tar.gz";
-    sha256 = "00f2wy6f0qng7qzga4iicyzl9j8b7mp6mrpfky5jxj93ms2w2rji";
+    url = "https://www.infodrom.org/projects/sysklogd/download/sysklogd-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index b8da10b305da..b6bc212582ba 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "2.23";
 
   src = fetchurl {
-    url = "http://ftp.nluug.nl/pub/editors/${pname}/${pname}-${version}.src.tar.gz";
-    sha256 = "0v1ipynyjklb3chd1vq26a21sjjg66sir57gi2kkrbwnpk195a9z";
+    url = "https://ftp.nluug.nl/pub/editors/${pname}/${pname}-${version}.src.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/te/telepathy-idle/package.nix b/pkgs/by-name/te/telepathy-idle/package.nix
index 52559e120270..d302171acaff 100644
--- a/pkgs/by-name/te/telepathy-idle/package.nix
+++ b/pkgs/by-name/te/telepathy-idle/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "0.2.2";
 
   src = fetchurl {
-    url = "http://telepathy.freedesktop.org/releases/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-g4fiXl+wtMvnAeXcCS1mbWUQuDP9Pn5GLpFw027DwV8=";
+    url = "https://telepathy.freedesktop.org/releases/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/te/tet/package.nix b/pkgs/by-name/te/tet/package.nix
index f7bf33c98e13..1f93d3996449 100644
--- a/pkgs/by-name/te/tet/package.nix
+++ b/pkgs/by-name/te/tet/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation ({
   pname = "tet";
 
   src = fetchurl {
-    url = "http://tetworks.opengroup.org/downloads/38/software/Sources/3.8/tet3.8-src.tar.gz";
-    sha256 = "1j57hv56df38w249l595b8rsgmsyvjkbysai03a9724gax5jl9av";
+    url = "https://tetworks.opengroup.org/downloads/38/software/Sources/3.8/tet3.8-src.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patchPhase = "chmod +x configure";
diff --git a/pkgs/by-name/te/texi2mdoc/package.nix b/pkgs/by-name/te/texi2mdoc/package.nix
index ba806fede6a4..88d9a0c7631d 100644
--- a/pkgs/by-name/te/texi2mdoc/package.nix
+++ b/pkgs/by-name/te/texi2mdoc/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.1.2";
 
   src = fetchurl {
-    url = "http://mdocml.bsd.lv/texi2mdoc/snapshots/texi2mdoc-${version}.tgz";
-    sha256 = "1zjb61ymwfkw6z5g0aqmsn6qpw895zdxv7fv3059gj3wqa3zsibs";
+    url = "https://mdocml.bsd.lv/texi2mdoc/snapshots/texi2mdoc-${version}.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/te/textadept/deps.nix b/pkgs/by-name/te/textadept/deps.nix
index 0018eb15849a..2187a58d3858 100644
--- a/pkgs/by-name/te/textadept/deps.nix
+++ b/pkgs/by-name/te/textadept/deps.nix
@@ -21,13 +21,13 @@
   };
   # lua
   "lua-5.4.6.tar.gz" = {
-    url = "http://www.lua.org/ftp/lua-5.4.6.tar.gz";
-    sha256 = "sha256-fV6huctqoLWco93hxq3LV++DobqOVDLA7NBr9DmzrYg=";
+    url = "https://www.lua.org/ftp/lua-5.4.6.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   # lpeg
   "lpeg-1.1.0.tar.gz" = {
-    url = "http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz";
-    sha256 = "sha256-SxVdZ9IkbB/6ete8RmweqJm7xA/vAlfMnAPOy67UNSo=";
+    url = "https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   # luafilesystem
   "v1_8_0.zip" = {
@@ -36,13 +36,13 @@
   };
   # cdk
   "t20200923.tar.gz" = {
-    url = "http://github.com/ThomasDickey/cdk-snapshots/archive/refs/tags/t20200923.tar.gz";
-    sha256 = "sha256-rjL4oMSDJZWAZJ8pG8FApfpvrVNJvY+6D8ZV+gwvDnI=";
+    url = "https://github.com/ThomasDickey/cdk-snapshots/archive/refs/tags/t20200923.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   # libtermkey
   "libtermkey-0.22.tar.gz" = {
-    url = "http://www.leonerd.org.uk/code/libtermkey/libtermkey-0.22.tar.gz";
-    sha256 = "sha256-aUW9PEqqg9qD2AoEXFVj2k7dfQN0xiwNNa7AnrMBRgA=";
+    url = "https://www.leonerd.org.uk/code/libtermkey/libtermkey-0.22.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   # lua-std-regex
   "1.0.zip" = {
diff --git a/pkgs/by-name/ti/tie/package.nix b/pkgs/by-name/ti/tie/package.nix
index f3a7f06dca1d..90cd7080021a 100644
--- a/pkgs/by-name/ti/tie/package.nix
+++ b/pkgs/by-name/ti/tie/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "2.4";
 
   src = fetchurl {
-    url = "http://mirrors.ctan.org/web/tie/${pname}-${version}.tar.gz";
-    sha256 = "1m5952kdfffiz33p1jw0wv7dh272mmw28mpxw9v7lkb352zv4xsj";
+    url = "https://mirrors.ctan.org/web/tie/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
index d58af72e1a87..8e1a192ab924 100644
--- a/pkgs/by-name/ti/tigerjython/package.nix
+++ b/pkgs/by-name/ti/tigerjython/package.nix
@@ -31,8 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # - Unselect "Save Error Pages" and hit "Save Page" again.
   # - Wait for the archive link to be generated and copy it to the url field - adjust hash accordingly.
   src = fetchurl {
-    url = "http://web.archive.org/web/20250104142121/https://tjgroup.ch/download/TigerJython.tar.gz";
-    hash = "sha256-V/POFftRs/jjgNaHOrKcW2AdlQY2yjO+xiwJi63oECo=";
+    url = "https://web.archive.org/web/20250104142121/https://tjgroup.ch/download/TigerJython.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
index 69c6ade37992..0451a92d363e 100644
--- a/pkgs/by-name/ti/tinycdb/package.nix
+++ b/pkgs/by-name/ti/tinycdb/package.nix
@@ -54,8 +54,8 @@ stdenv.mkDerivation rec {
     );
 
   src = fetchurl {
-    url = "http://www.corpit.ru/mjt/tinycdb/${pname}-${version}.tar.gz";
-    sha256 = "sha256-wyG5BekCwsqZo/+Kjd39iCMkf+Ht7IpLuF+Dhpxjn7g=";
+    url = "https://www.corpit.ru/mjt/tinycdb/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ti/titanion/package.nix b/pkgs/by-name/ti/titanion/package.nix
index 93a7a9269a1f..ba252dca8c53 100644
--- a/pkgs/by-name/ti/titanion/package.nix
+++ b/pkgs/by-name/ti/titanion/package.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3";
 
   src = fetchurl {
-    url = "http://abagames.sakura.ne.jp/windows/ttn${
+    url = "https://abagames.sakura.ne.jp/windows/ttn${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
-    hash = "sha256-fR0cufi6dU898wP8KGl/vxbfQJzMmMxlYZ3QNGLajfM=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/to/torus-trooper/package.nix b/pkgs/by-name/to/torus-trooper/package.nix
index 7043ce8e51b5..8bdb939921c4 100644
--- a/pkgs/by-name/to/torus-trooper/package.nix
+++ b/pkgs/by-name/to/torus-trooper/package.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.22";
 
   src = fetchurl {
-    url = "http://abagames.sakura.ne.jp/windows/tt${
+    url = "https://abagames.sakura.ne.jp/windows/tt${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
-    sha256 = "1yhki1fdp3fi4y2iq12vca69f6k38dqjaw9z4lwcxky5kbgb7jvg";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/tt/ttf-envy-code-r/package.nix b/pkgs/by-name/tt/ttf-envy-code-r/package.nix
index 2f3765f8a3b5..9522c19b62cf 100644
--- a/pkgs/by-name/tt/ttf-envy-code-r/package.nix
+++ b/pkgs/by-name/tt/ttf-envy-code-r/package.nix
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation rec {
   version = "PR7";
 
   src = fetchzip {
-    url = "http://download.damieng.com/fonts/original/EnvyCodeR-${version}.zip";
-    hash = "sha256-pJqC/sbNjxEwbVf2CVoXMBI5zvT3DqzRlKSqFT8I2sM=";
+    url = "https://download.damieng.com/fonts/original/EnvyCodeR-${version}.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/tu/tumiki-fighters/package.nix b/pkgs/by-name/tu/tumiki-fighters/package.nix
index 85bf974bcaf4..3a05cd6b0747 100644
--- a/pkgs/by-name/tu/tumiki-fighters/package.nix
+++ b/pkgs/by-name/tu/tumiki-fighters/package.nix
@@ -26,10 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.21";
 
   src = fetchurl {
-    url = "http://abagames.sakura.ne.jp/windows/tf${
+    url = "https://abagames.sakura.ne.jp/windows/tf${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
-    sha256 = "0djykfc1r8ysapklm621h89ana1c4qzc1m5nr9bqw4iccnmvwk3p";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/uc/ucs-fonts/package.nix b/pkgs/by-name/uc/ucs-fonts/package.nix
index 6058f6e92eeb..aa55e2d697d3 100644
--- a/pkgs/by-name/uc/ucs-fonts/package.nix
+++ b/pkgs/by-name/uc/ucs-fonts/package.nix
@@ -13,16 +13,16 @@ stdenv.mkDerivation {
 
   srcs = [
     (fetchurl {
-      url = "http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts.tar.gz";
-      sha256 = "12hgizg25fzmk10wjl0c88x97h3pg5r9ga122s3y28wixz6x2bvh";
+      url = "https://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchurl {
-      url = "http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-asian.tar.gz";
-      sha256 = "0ibjy4xpz5j373hsdr8bx99czfpclqmviwwv768j8n7z12z3wa51";
+      url = "https://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-asian.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
     (fetchurl {
-      url = "http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-75dpi100dpi.tar.gz";
-      sha256 = "08vqr8yb636xa1s28vf3pm22dzkia0gisvsi2svqjqh4kk290pzh";
+      url = "https://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-75dpi100dpi.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     })
   ];
 
diff --git a/pkgs/by-name/ud/udig/package.nix b/pkgs/by-name/ud/udig/package.nix
index 17696713099a..72af725252b3 100644
--- a/pkgs/by-name/ud/udig/package.nix
+++ b/pkgs/by-name/ud/udig/package.nix
@@ -14,12 +14,12 @@ let
 
   srcs = {
     x86_64-linux = fetchurl {
-      url = "http://udig.refractions.net/files/downloads/udig-${version}.linux.gtk.x86_64.zip";
-      hash = "sha256-ijuSWq1jSsB8K653bjcUdNwVGZscDaTuegBr01oNEg4=";
+      url = "https://udig.refractions.net/files/downloads/udig-${version}.linux.gtk.x86_64.zip";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
     x86_64-darwin = fetchurl {
-      url = "http://udig.refractions.net/files/downloads/udig-${version}.macosx.cocoa.x86_64.zip";
-      hash = "sha256-Ihk3InHB3/tEYRqH2ozhokz2GN8Gfig5DJkO/8P1LJs=";
+      url = "https://udig.refractions.net/files/downloads/udig-${version}.macosx.cocoa.x86_64.zip";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
   };
   src =
diff --git a/pkgs/by-name/ud/udns/package.nix b/pkgs/by-name/ud/udns/package.nix
index abc1d21d27f4..a11e05bea1ce 100644
--- a/pkgs/by-name/ud/udns/package.nix
+++ b/pkgs/by-name/ud/udns/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   buildPhase = "make staticlib sharedlib rblcheck_s dnsget_s";
 
   src = fetchurl {
-    url = "http://www.corpit.ru/mjt/udns/${pname}-${version}.tar.gz";
-    sha256 = "sha256-aWotDVGNqYXZdaZeEdFm8/V829HUI3aguFMH9JYBxug=";
+    url = "https://www.corpit.ru/mjt/udns/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # udns uses a very custom build and hardcodes a .so name in a few places.
diff --git a/pkgs/by-name/ui/uif2iso/package.nix b/pkgs/by-name/ui/uif2iso/package.nix
index b20265bbf896..9293e4bfecf2 100644
--- a/pkgs/by-name/ui/uif2iso/package.nix
+++ b/pkgs/by-name/ui/uif2iso/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation {
   version = "0.1.7";
 
   src = fetchurl {
-    url = "http://aluigi.altervista.org/mytoolz/uif2iso.zip";
-    sha256 = "1v18fmlzhkkhv8xdc9dyvl8vamwg3ka4dsrg7vvmk1f2iczdx3dp";
+    url = "https://aluigi.altervista.org/mytoolz/uif2iso.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index 7c3aa2a186bd..f2bec3773c33 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation {
   name = "uni-vga";
 
   src = fetchurl {
-    url = "http://www.inp.nsk.su/~bolkhov/files/fonts/univga/uni-vga.tgz";
-    sha256 = "05sns8h5yspa7xkl81ri7y1yxf5icgsnl497f3xnaryhx11s2rv6";
+    url = "https://www.inp.nsk.su/~bolkhov/files/fonts/univga/uni-vga.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs =
diff --git a/pkgs/by-name/ur/urbanterror/package.nix b/pkgs/by-name/ur/urbanterror/package.nix
index 9418695c9be8..e2d21e889523 100644
--- a/pkgs/by-name/ur/urbanterror/package.nix
+++ b/pkgs/by-name/ur/urbanterror/package.nix
@@ -20,10 +20,10 @@ let
 
   urbanterror-maps = fetchzip {
     name = "urbanterror-maps";
-    url = "http://cdn.urbanterror.info/urt/43/releases/zips/UrbanTerror${
+    url = "https://cdn.urbanterror.info/urt/43/releases/zips/UrbanTerror${
       builtins.replaceStrings [ "." ] [ "" ] version
     }_full.zip";
-    hash = "sha256-C6Gb5PPECAOjQhmkrzkV6dpY/zHVtUj9oq3507o2PUI=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   urbanterror-source = fetchzip {
diff --git a/pkgs/by-name/us/usb-modeswitch/data.nix b/pkgs/by-name/us/usb-modeswitch/data.nix
index ba701dd43a5a..0165e2a946ff 100644
--- a/pkgs/by-name/us/usb-modeswitch/data.nix
+++ b/pkgs/by-name/us/usb-modeswitch/data.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "20191128";
 
   src = fetchurl {
-    url = "http://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
-    sha256 = "1ygahl3r26r38ai8yyblq9nhf3v5i6n6r6672p5wf88wg5h9n0rz";
+    url = "https://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/us/usb-modeswitch/package.nix b/pkgs/by-name/us/usb-modeswitch/package.nix
index 64b80c039216..d0f259032228 100644
--- a/pkgs/by-name/us/usb-modeswitch/package.nix
+++ b/pkgs/by-name/us/usb-modeswitch/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "2.6.0";
 
   src = fetchurl {
-    url = "http://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
-    sha256 = "18wbbxc5cfsmikba0msdvd5qlaga27b32nhrzicyd9mdddp265f2";
+    url = "https://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/we/weather/package.nix b/pkgs/by-name/we/weather/package.nix
index 8f11d236ecba..5f1817e16cd4 100644
--- a/pkgs/by-name/we/weather/package.nix
+++ b/pkgs/by-name/we/weather/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   pname = "weather";
 
   src = fetchurl {
-    url = "http://fungi.yuggoth.org/weather/src/${pname}-${version}.tar.xz";
-    sha256 = "sha256-wn3cpgfrlqntMIiVFh4317DrbGgQ4YRnFz3KHXacTw4=";
+    url = "https://fungi.yuggoth.org/weather/src/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/wo/wordnet/package.nix b/pkgs/by-name/wo/wordnet/package.nix
index 95c92c7c8e18..b99c973ee762 100644
--- a/pkgs/by-name/wo/wordnet/package.nix
+++ b/pkgs/by-name/wo/wordnet/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "3.0";
   pname = "wordnet";
   src = fetchurl {
-    url = "http://wordnetcode.princeton.edu/${version}/WordNet-${version}.tar.bz2";
-    sha256 = "08pgjvd2vvmqk3h641x63nxp7wqimb9r30889mkyfh2agc62sjbc";
+    url = "https://wordnetcode.princeton.edu/${version}/WordNet-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index da3519ae0fd4..860db7dd94a1 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
   version = "${majorVersion}.${minorVersion}${versionSuffix}";
 
   src = fetchurl {
-    url = "http://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${version}-src.tgz";
-    sha256 = "sha256-gcC6REfZentIPEDhGznUSYu8mvVfpPeMz/Bks+N43Fk=";
+    url = "https://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${version}-src.tgz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildFlags = lib.optional stdenv.hostPlatform.isLinux "unix";
diff --git a/pkgs/by-name/xc/xcowsay/package.nix b/pkgs/by-name/xc/xcowsay/package.nix
index 9d002fbcdbb2..e4759f02109d 100644
--- a/pkgs/by-name/xc/xcowsay/package.nix
+++ b/pkgs/by-name/xc/xcowsay/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "1.6";
 
   src = fetchurl {
-    url = "http://www.nickg.me.uk/files/xcowsay-${version}.tar.gz";
-    sha256 = "sha256-RqzoZP8o0tIfS3BY8CleGNAEGhIMEHipUfpDxOD1yMU=";
+    url = "https://www.nickg.me.uk/files/xcowsay-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index af1efc08bded..f04318274beb 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "1.1";
 
   src = fetchurl {
-    url = "http://xearth.org/${pname}-${version}.tar.gz";
-    hash = "sha256-vLFAfMNbP23TYGssYHInO2qRLL2e0a4i+y0maUVBMJw=";
+    url = "https://xearth.org/${pname}-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = "sed -i '48i #include <stdlib.h>' gifout.c";
diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 5dfb04c6b195..b5f2b3b94399 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4.57-dev_2025-04-19_14-28";
 
   src = fetchurl {
-    url = "http://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-EeaUd81fqiPDqHiMP86E9gtdFi545PIBfCgb1i5Z5i0=";
+    url = "https://xmage.today/files/mage-full_${finalAttrs.version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preferLocalBuild = true;
diff --git a/pkgs/by-name/xx/xxgdb/package.nix b/pkgs/by-name/xx/xxgdb/package.nix
index 1942e11a88e2..8ac93375e9d4 100644
--- a/pkgs/by-name/xx/xxgdb/package.nix
+++ b/pkgs/by-name/xx/xxgdb/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.12";
 
   src = fetchurl {
-    url = "http://deb.debian.org/debian/pool/main/x/xxgdb/xxgdb_${finalAttrs.version}.orig.tar.gz";
-    sha256 = "0jwazg99wk2l7r390ggw0yr8xipl07bp0qynni141xss530i6d1a";
+    url = "https://deb.debian.org/debian/pool/main/x/xxgdb/xxgdb_${finalAttrs.version}.orig.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ya/yabasic/package.nix b/pkgs/by-name/ya/yabasic/package.nix
index 3f6385f565af..66251c16ee97 100644
--- a/pkgs/by-name/ya/yabasic/package.nix
+++ b/pkgs/by-name/ya/yabasic/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.91.3";
 
   src = fetchurl {
-    url = "http://www.yabasic.de/download/yabasic-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+sS3kfWhM4Wwr0SGvkx85eTjXxc9WBvEU3J0Xy4Dcfo=";
+    url = "https://www.yabasic.de/download/yabasic-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ze/zeroad-data/package.nix b/pkgs/by-name/ze/zeroad-data/package.nix
index 1a2fc18052ec..924d8495a277 100644
--- a/pkgs/by-name/ze/zeroad-data/package.nix
+++ b/pkgs/by-name/ze/zeroad-data/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   inherit (zeroad-unwrapped) version;
 
   src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
-    hash = "sha256-PkiFWrjh74EnAzhGLIJwsBUhPxT14FSquSrXTV6lneo=";
+    url = "https://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 58298f94c1ea..624f24eba610 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -45,8 +45,8 @@ stdenv.mkDerivation rec {
   version = "0.27.0";
 
   src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
-    hash = "sha256-qpSFcAl1DV9h2/AWvBUOO9y9s6zfyK0gtzq4tD6aG6Y=";
+    url = "https://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/zi/zita-alsa-pcmi/package.nix b/pkgs/by-name/zi/zita-alsa-pcmi/package.nix
index 506ea72b194c..0d22ddba5735 100644
--- a/pkgs/by-name/zi/zita-alsa-pcmi/package.nix
+++ b/pkgs/by-name/zi/zita-alsa-pcmi/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "zita-alsa-pcmi";
   version = "0.6.1";
   src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-iil6zj16R0Ex7T+jIQacExM3eFtWojfW8WjIXueW1Ww=";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ alsa-lib ];
diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 6320c11050b8..6dbaa2bc8c6a 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   pname = "zita-convolver";
   version = "4.0.3";
   src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "0prji66p86z2bzminywkwchr5bfgxcg2i8y803pydd1hzf2198cs";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ fftwFloat ];
diff --git a/pkgs/by-name/zt/ztools/package.nix b/pkgs/by-name/zt/ztools/package.nix
index 1baf1fe466c8..bf44ba87093e 100644
--- a/pkgs/by-name/zt/ztools/package.nix
+++ b/pkgs/by-name/zt/ztools/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "7/3.1";
 
   src = fetchurl {
-    url = "http://mirror.ifarchive.org/if-archive/infocom/tools/ztools/ztools731.tar.gz";
-    hash = "sha256-vlQX0/fCAr88KJwMnYUSROFOg9tfVK5Hz58AUDuhNXg=";
+    url = "https://mirror.ifarchive.org/if-archive/infocom/tools/ztools/ztools731.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/data/icons/tango-icon-theme/default.nix b/pkgs/data/icons/tango-icon-theme/default.nix
index 5d9a4883b7ba..f996575a77ca 100644
--- a/pkgs/data/icons/tango-icon-theme/default.nix
+++ b/pkgs/data/icons/tango-icon-theme/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   version = "0.8.90";
 
   src = fetchurl {
-    url = "http://tango.freedesktop.org/releases/tango-icon-theme-${version}.tar.gz";
-    sha256 = "13n8cpml71w6zfm2jz5fa7r1z18qlzk4gv07r6n1in2p5l1xi63f";
+    url = "https://tango.freedesktop.org/releases/tango-icon-theme-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [ ./rsvg-convert.patch ];
diff --git a/pkgs/desktops/enlightenment/rage/default.nix b/pkgs/desktops/enlightenment/rage/default.nix
index fe3a2b8c7279..0afa0aa46008 100644
--- a/pkgs/desktops/enlightenment/rage/default.nix
+++ b/pkgs/desktops/enlightenment/rage/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "0.4.0";
 
   src = fetchurl {
-    url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "03yal7ajh57x2jhmygc6msf3gzvqkpmzkqzj6dnam5sim8cq9rbw";
+    url = "https://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml.nix b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
index 2305055e0c24..16bab5e8169a 100644
--- a/pkgs/development/compilers/ocaml/ber-metaocaml.nix
+++ b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
   };
 
   metaocaml = fetchurl {
-    url = "http://okmij.org/ftp/ML/ber-metaocaml-${metaocamlPatch}.tar.gz";
-    sha256 = "sha256-vvq3xI4jSAsrXcDk97TPbFDYgO9NcQeN/yBcUbcb/y0=";
+    url = "https://okmij.org/ftp/ML/ber-metaocaml-${metaocamlPatch}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   x11env = buildEnv {
diff --git a/pkgs/development/compilers/smlnj/bootstrap.nix b/pkgs/development/compilers/smlnj/bootstrap.nix
index ec9db0755fdc..07464930e473 100644
--- a/pkgs/development/compilers/smlnj/bootstrap.nix
+++ b/pkgs/development/compilers/smlnj/bootstrap.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "110.91";
 
   src = fetchurl {
-    url = "http://smlnj.cs.uchicago.edu/dist/working/${version}/smlnj-x86-${version}.pkg";
-    sha256 = "12jn50h5jz0ac1vzld2mb94p1dyc8h0mk0hip2wj5xqk1dbzwxl4";
+    url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/smlnj-x86-${version}.pkg";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/development/libraries/celt/0.5.1.nix b/pkgs/development/libraries/celt/0.5.1.nix
index ce69981e82e6..538e87a5f295 100644
--- a/pkgs/development/libraries/celt/0.5.1.nix
+++ b/pkgs/development/libraries/celt/0.5.1.nix
@@ -6,8 +6,8 @@ callPackage ./generic.nix (
     version = "0.5.1.3";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
-      sha256 = "0bkam9z5vnrxpbxkkh9kw6yzjka9di56h11iijikdd1f71l5nbpw";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
     # Don't build tests due to badness with ec_ilog
diff --git a/pkgs/development/libraries/celt/0.7.nix b/pkgs/development/libraries/celt/0.7.nix
index 5b17c0b0618e..ca5f35bb50ce 100644
--- a/pkgs/development/libraries/celt/0.7.nix
+++ b/pkgs/development/libraries/celt/0.7.nix
@@ -6,8 +6,8 @@ callPackage ./generic.nix (
     version = "0.7.1";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
-      sha256 = "0rihjgzrqcprsv8a1pmiglwik7xqbs2yw3fwd6gb28chnpgy5w4k";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
   }
 )
diff --git a/pkgs/development/libraries/celt/default.nix b/pkgs/development/libraries/celt/default.nix
index 66bafff16584..7e6d87bdfefc 100644
--- a/pkgs/development/libraries/celt/default.nix
+++ b/pkgs/development/libraries/celt/default.nix
@@ -6,8 +6,8 @@ callPackage ./generic.nix (
     version = "0.11.3";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
-      sha256 = "0dh893wqbh0q4a0x1xyqryykmnhpv7mkblpch019s04a99fq2r3y";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
   }
 )
diff --git a/pkgs/development/libraries/java/rhino/default.nix b/pkgs/development/libraries/java/rhino/default.nix
index 8016c7374ea3..3cb2c8c23241 100644
--- a/pkgs/development/libraries/java/rhino/default.nix
+++ b/pkgs/development/libraries/java/rhino/default.nix
@@ -10,8 +10,8 @@
 
 let
   xbeans = fetchurl {
-    url = "http://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
-    sha256 = "1pb08d9j81d0wz5wj31idz198iwhqb7mch872n08jh1354rjlqwk";
+    url = "https://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
index 70692f514424..232be70b62dd 100644
--- a/pkgs/development/libraries/libagar/default.nix
+++ b/pkgs/development/libraries/libagar/default.nix
@@ -25,8 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.5.0";
 
   src = fetchurl {
-    url = "http://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
-    sha256 = "001wcqk5z67qg0raw9zlwmv62drxiwqykvsbk10q2mrc6knjsd42";
+    url = "https://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   preConfigure = ''
diff --git a/pkgs/development/libraries/libdvdnav/default.nix b/pkgs/development/libraries/libdvdnav/default.nix
index 4b216465a539..f721519a633a 100644
--- a/pkgs/development/libraries/libdvdnav/default.nix
+++ b/pkgs/development/libraries/libdvdnav/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "6.1.1";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libdvdnav/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
+    url = "https://get.videolan.org/libdvdnav/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
index 5daa6063932f..ac68ad040858 100644
--- a/pkgs/development/libraries/libdvdread/default.nix
+++ b/pkgs/development/libraries/libdvdread/default.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
   version = "6.1.3";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libdvdread/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-zjVFSZeiCMvlDpEjLw5z+xrDRxllgToTuHMKjxihU2k=";
+    url = "https://get.videolan.org/libdvdread/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ libdvdcss ];
diff --git a/pkgs/development/libraries/libunique/3.x.nix b/pkgs/development/libraries/libunique/3.x.nix
index 56c2db308652..6c4c17103f2c 100644
--- a/pkgs/development/libraries/libunique/3.x.nix
+++ b/pkgs/development/libraries/libunique/3.x.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
   srcName = "libunique-${version}";
 
   src = fetchurl {
-    url = "http://ftp.gnome.org/pub/GNOME/sources/libunique/${majorVer}/${srcName}.tar.xz";
-    sha256 = "0f70lkw66v9cj72q0iw1s2546r6bwwcd8idcm3621fg2fgh2rw58";
+    url = "https://ftp.gnome.org/pub/GNOME/sources/libunique/${majorVer}/${srcName}.tar.xz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
index 2e770ce59fd8..1c2f79c80048 100644
--- a/pkgs/development/libraries/physics/hepmc3/default.nix
+++ b/pkgs/development/libraries/physics/hepmc3/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "3.3.1";
 
   src = fetchurl {
-    url = "http://hepmc.web.cern.ch/hepmc/releases/HepMC3-${version}.tar.gz";
-    sha256 = "sha256-CCQBYLDyjcMpOqTWHOZeLWfNWXrPb6ykOfLkZiX355M=";
+    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC3-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index 3803fd0b7d2a..98e8b9cde4e0 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   version = "1.2.1";
 
   src = fetchurl {
-    url = "http://downloads.us.xiph.org/releases/speex/speex-${version}.tar.gz";
-    sha256 = "sha256-S0TU8rOKNwotmKeDKf78VqDPk9HBvnACkhe6rmYo/uo=";
+    url = "https://downloads.us.xiph.org/releases/speex/speex-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/lisp-modules/asdf/2.26.nix b/pkgs/development/lisp-modules/asdf/2.26.nix
index f32376e594bf..335d60f4a201 100644
--- a/pkgs/development/lisp-modules/asdf/2.26.nix
+++ b/pkgs/development/lisp-modules/asdf/2.26.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "2.26";
 
   src = fetchurl {
-    url = "http://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
-    sha256 = "sha256-tuUuIlZcS+a0izXeJl3Ckp+/PYAWkZ0+Cw7blwkh9+M=";
+    url = "https://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/lisp-modules/asdf/3.1.nix b/pkgs/development/lisp-modules/asdf/3.1.nix
index 03943282c408..30c83213dc51 100644
--- a/pkgs/development/lisp-modules/asdf/3.1.nix
+++ b/pkgs/development/lisp-modules/asdf/3.1.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "3.1.7";
 
   src = fetchurl {
-    url = "http://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
-    sha256 = "sha256-+P+FLM1mr2KRdj7bfhWq4ync86bJS/uE0Jm/E/e4HL0=";
+    url = "https://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/lisp-modules/asdf/3.3.nix b/pkgs/development/lisp-modules/asdf/3.3.nix
index 1ec00123ecd3..2aa8e066b972 100644
--- a/pkgs/development/lisp-modules/asdf/3.3.nix
+++ b/pkgs/development/lisp-modules/asdf/3.3.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "3.3.6";
 
   src = fetchurl {
-    url = "http://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
-    sha256 = "sha256-NkjvNlLqJnBAfOxC9ECTtmuS5K+0v5ZXOw2xt8l7vgk=";
+    url = "https://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/development/lisp-modules/asdf/default.nix b/pkgs/development/lisp-modules/asdf/default.nix
index 583b087cde20..221ee92bd615 100644
--- a/pkgs/development/lisp-modules/asdf/default.nix
+++ b/pkgs/development/lisp-modules/asdf/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "3.3.4";
 
   src = fetchurl {
-    url = "http://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
-    sha256 = "sha256-/k7cmN0ymZUgpP4K+IWfhq85TkzfPjTR4QdUgV9n1x4=";
+    url = "https://common-lisp.net/project/asdf/archives/asdf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 734d2600fea8..aa23698016a3 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -628,8 +628,8 @@ final: prev: {
           hash = "sha256-arasJeX7yQ2Rg70RyepiGNvLdiyQz8Wn4HXrdTEIBBg=";
         }).outPath;
       src = fetchurl {
-        url = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
-        hash = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";
+        url = "https://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
+        hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
 
       disabled = luaOlder "5.1" || luaAtLeast "5.5";
@@ -1313,8 +1313,8 @@ final: prev: {
           sha256 = "181wzsj1mxjyia43y8zwaydxahnl7a70qzcgc8jhhgic7jyi9pgv";
         }).outPath;
       src = fetchurl {
-        url = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.3/lmathx.tar.gz";
-        sha256 = "1r0ax3lq4xx6469aqc6qlfl3jynlghzhl5j65mpdj0kyzv4nknzf";
+        url = "https://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.3/lmathx.tar.gz";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
 
       meta = {
@@ -3510,8 +3510,8 @@ final: prev: {
           sha256 = "1q2fv25wfbiqn49mqv26gs4pyllch311akcf7jjn27l5ik8ji5b6";
         }).outPath;
       src = fetchurl {
-        url = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.2/luuid.tar.gz";
-        sha256 = "1bfkj613d05yps3fivmz0j1bxf2zkg9g1yl0ifffgw0vy00hpnvm";
+        url = "https://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.2/luuid.tar.gz";
+        sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       };
 
       disabled = luaOlder "5.2" || luaAtLeast "5.4";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index db8acad7a77f..ceb90ab6ee52 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -343,8 +343,8 @@ in
             sha256 = "14rd625sipakm72wg6xqsbbglaxyjba9nsajsfyvhg0sz8qjgdya";
           }).outPath;
         src = fetchurl {
-          url = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.2/lmathx.tar.gz";
-          sha256 = "19dwa4z266l2njgi6fbq9rak4rmx2fsx1s0p9sl166ar3mnrdwz5";
+          url = "https://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.2/lmathx.tar.gz";
+          sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
         };
       }
     else
diff --git a/pkgs/development/ocaml-modules/cryptgps/default.nix b/pkgs/development/ocaml-modules/cryptgps/default.nix
index b69342f19add..7bf83124821b 100644
--- a/pkgs/development/ocaml-modules/cryptgps/default.nix
+++ b/pkgs/development/ocaml-modules/cryptgps/default.nix
@@ -15,8 +15,8 @@ else
     version = "0.2.1";
 
     src = fetchurl {
-      url = "http://download.camlcity.org/download/cryptgps-0.2.1.tar.gz";
-      sha256 = "1mp7i42cm9w9grmcsa69m3h1ycpn6a48p43y4xj8rsc12x9nav3s";
+      url = "https://download.camlcity.org/download/cryptgps-0.2.1.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index 3a5f5a8e368b..525c65340b5d 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "1.1";
   pname = "ocaml${ocaml.version}-elina";
   src = fetchurl {
-    url = "http://files.sri.inf.ethz.ch/elina-${version}.tar.gz";
-    sha256 = "1nymykskq1yx87y4xl6hl9i4q6kv0qaq25rniqgl1bfn883p1ysc";
+    url = "https://files.sri.inf.ethz.ch/elina-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # fails with make 4.4
diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
index 61892116d6e9..76fa53adfa08 100644
--- a/pkgs/development/ocaml-modules/hmap/default.nix
+++ b/pkgs/development/ocaml-modules/hmap/default.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   name = "ocaml${ocaml.version}-${pname}-${version}";
 
   src = fetchurl {
-    url = "http://erratique.ch/software/hmap/releases/${pname}-${version}.tbz";
-    sha256 = "10xyjy4ab87z7jnghy0wnla9wrmazgyhdwhr4hdmxxdn28dxn03a";
+    url = "https://erratique.ch/software/hmap/releases/${pname}-${version}.tbz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/lutils/default.nix b/pkgs/development/ocaml-modules/lutils/default.nix
index 2130900625f5..0420ca7ee61a 100644
--- a/pkgs/development/ocaml-modules/lutils/default.nix
+++ b/pkgs/development/ocaml-modules/lutils/default.nix
@@ -13,8 +13,8 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.02";
 
   src = fetchurl {
-    url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lutils.v${version}.tgz";
-    hash = "sha512:d3c3b80286b1aa236ba922d9e18a133721fc80126c8b89520fb811dce9400e217aaa75b5d49e03988be7f6bf5f2e1a391d02ceeaa5ec0a0cd5ce218083a29514";
+    url = "https://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lutils.v${version}.tgz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocamlnat/default.nix b/pkgs/development/ocaml-modules/ocamlnat/default.nix
index 8729a4cc71fb..3757071de612 100644
--- a/pkgs/development/ocaml-modules/ocamlnat/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnat/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "0.1.1";
 
   src = fetchurl {
-    url = "http://benediktmeurer.de/files/source/${pname}-${version}.tar.bz2";
-    sha256 = "0dyvy0j6f47laxhnadvm71z1py9hz9zd49hamf6bij99cggb2ij1";
+    url = "https://benediktmeurer.de/files/source/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index 72ecf9ada9cb..4798d0fa6679 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -22,8 +22,8 @@ lib.throwIf (lib.versionOlder ocaml.version "4.02" || lib.versionAtLeast ocaml.v
     version = "4.1.9";
 
     src = fetchurl {
-      url = "http://download.camlcity.org/download/ocamlnet-${version}.tar.gz";
-      sha256 = "1vlwxjxr946gdl61a1d7yk859cijq45f60dhn54ik3w4g6cx33pr";
+      url = "https://download.camlcity.org/download/ocamlnet-${version}.tar.gz";
+      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/rdbg/default.nix b/pkgs/development/ocaml-modules/rdbg/default.nix
index 11aca2dd4e4e..de451edb152c 100644
--- a/pkgs/development/ocaml-modules/rdbg/default.nix
+++ b/pkgs/development/ocaml-modules/rdbg/default.nix
@@ -14,8 +14,8 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/rdbg.v${version}.tgz";
-    hash = "sha512:6076eaa3608a313f8ac71a4f5aa4fcc64aeb0c646d581e5035110d4c80f94de34f2ba26f90a9a1e92a7f788c9e799f1f7b0e3728c853a21983ad732f0ee60352";
+    url = "https://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/rdbg.v${version}.tgz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
index c541ddd2ba7d..23a35c65765b 100644
--- a/pkgs/development/python-modules/omniorbpy/default.nix
+++ b/pkgs/development/python-modules/omniorbpy/default.nix
@@ -13,8 +13,8 @@ buildPythonPackage rec {
   pyproject = false;
 
   src = fetchurl {
-    url = "http://downloads.sourceforge.net/omniorb/omniORBpy-${version}.tar.bz2";
-    hash = "sha256-y1cX1BKhAbr0MPWYysfWkjGITa5DctjirfPd7rxffrs=";
+    url = "https://downloads.sourceforge.net/omniorb/omniORBpy-${version}.tar.bz2";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   outputs = [
diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
index d227d8ac5f8a..2ad9061aebdd 100644
--- a/pkgs/development/python-modules/python-efl/default.nix
+++ b/pkgs/development/python-modules/python-efl/default.nix
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   disabled = pythonAtLeast "3.13";
 
   src = fetchurl {
-    url = "http://download.enlightenment.org/rel/bindings/python/python-efl-${version}.tar.xz";
-    hash = "sha256-3Ns5fhIHihnpDYDnxvPP00WIZL/o1UWLzgNott4GKNc=";
+    url = "https://download.enlightenment.org/rel/bindings/python/python-efl-${version}.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
index 12d9290417af..6318972f1756 100644
--- a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
+++ b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
@@ -12,8 +12,8 @@ mkTclDerivation rec {
   version = "0.9.6";
 
   src = fetchzip {
-    url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
-    hash = "sha256-zN855tb9JQUtcB7K1DeAjUBrqhoNH44KbeHwp3qewqw=";
+    url = "https://tdom.org/downloads/tdom-${version}-src.tgz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index 36fdccc01c5a..12e3324cf32d 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   version = "1.0c";
 
   icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/duckmarines.png";
-    sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
+    url = "https://tangramgames.dk/img/thumb/duckmarines.png";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   desktopItem = makeDesktopItem {
diff --git a/pkgs/games/liquidwar/5.nix b/pkgs/games/liquidwar/5.nix
index 1d49a6cef6e7..db68f66d6413 100644
--- a/pkgs/games/liquidwar/5.nix
+++ b/pkgs/games/liquidwar/5.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   version = "5.6.5";
   pname = "liquidwar5";
   src = fetchurl {
-    url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
-    sha256 = "2tCqhN1BbK0FVCHtm0DfOe+ueNPfdZwFg8ZMVPfy/18=";
+    url = "https://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [ allegro ];
diff --git a/pkgs/games/mrrescue/default.nix b/pkgs/games/mrrescue/default.nix
index c42364f0d71d..77cd4c4e93d7 100644
--- a/pkgs/games/mrrescue/default.nix
+++ b/pkgs/games/mrrescue/default.nix
@@ -13,8 +13,8 @@ let
   version = "1.02d";
 
   icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/mrrescue.png";
-    sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
+    url = "https://tangramgames.dk/img/thumb/mrrescue.png";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   desktopItem = makeDesktopItem {
diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index b44853fff88e..eb4562c72ea1 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   version = "20250627.8314b03";
 
   src = fetchurl {
-    url = "http://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${version}.tar.gz";
-    hash = "sha256-av7ub9GnI+VwkTGafSB1J9YfCpjZOs2UMKVycMvzXwI=";
+    url = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sgt-puzzles-menu = fetchurl {
diff --git a/pkgs/games/warsow/default.nix b/pkgs/games/warsow/default.nix
index d586265e581e..a4e1e82fa34b 100644
--- a/pkgs/games/warsow/default.nix
+++ b/pkgs/games/warsow/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "2.1.2";
 
   src = fetchurl {
-    url = "http://warsow.net/${pname}-${version}.tar.gz";
-    sha256 = "07y2airw5qg3s1bf1c63a6snjj22riz0mqhk62jmfm9nrarhavrc";
+    url = "https://warsow.net/${pname}-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 733aa6288957..adf87abf4fcc 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation rec {
   version = "2.24.4";
 
   src = fetchzip {
-    url = "http://lilypond.org/download/sources/v${lib.versions.majorMinor version}/lilypond-${version}.tar.gz";
-    hash = "sha256-UYdORvodrVchxslOxpMiXrAh7DtB9sWp9yqZU/jeB9Y=";
+    url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor version}/lilypond-${version}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   postInstall = ''
diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 92203c758a57..0911de3fc7f5 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -46,8 +46,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://www.ffado.org/files/libffado-${version}.tgz";
-    hash = "sha256-xELFL60Ryv1VE7tOhGyFHxAchIT4karFRe0ZDo/U0Q8=";
+    url = "https://www.ffado.org/files/libffado-${version}.tgz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   prePatch =
diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index fb50f3b31437..41a15b61a901 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -173,9 +173,9 @@ let
     };
 
   mp3-202 = fetchsvn {
-    url = "http://svn.digium.com/svn/thirdparty/mp3/trunk";
+    url = "https://svn.digium.com/svn/thirdparty/mp3/trunk";
     rev = "202";
-    sha256 = "1s9idx2miwk178sa731ig9r4fzx4gy1q8xazfqyd7q4lfd70s1cy";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   asterisk-opus = fetchFromGitHub {
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index b07fd401f798..92f6e42f174e 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -69,8 +69,8 @@ stdenv.mkDerivation rec {
   version = "17.0";
 
   src = fetchurl {
-    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
-    hash = "sha256-BTeU1mcaPjl9hJ5HioC4KmPLnYyilr01tzMXu1zrh7U=";
+    url = "https://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   patches = [
diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index 73861bb3fadf..14df1d178f0e 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -138,8 +138,8 @@ rec {
           ];
           input = fetchurl {
             name = "test_dvipng.tex";
-            url = "http://git.savannah.nongnu.org/cgit/dvipng.git/plain/test_dvipng.tex?id=b872753590a18605260078f56cbd6f28d39dc035";
-            sha256 = "1pjpf1jvwj2pv5crzdgcrzvbmn7kfmgxa39pcvskl4pa0c9hl88n";
+            url = "https://git.savannah.nongnu.org/cgit/dvipng.git/plain/test_dvipng.tex?id=b872753590a18605260078f56cbd6f28d39dc035";
+            sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
           };
         }
         ''
diff --git a/pkgs/tools/archivers/zpaq/zpaqd.nix b/pkgs/tools/archivers/zpaq/zpaqd.nix
index 7a56de6a2cd2..df6069d7f299 100644
--- a/pkgs/tools/archivers/zpaq/zpaqd.nix
+++ b/pkgs/tools/archivers/zpaq/zpaqd.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   version = "715";
 
   src = fetchurl {
-    url = "http://mattmahoney.net/dc/zpaqd${version}.zip";
-    sha256 = "sha256-Mx87Zt0AASk0ZZCjyTzYbhlYJAXBlb59OpUWsqynyCA=";
+    url = "https://mattmahoney.net/dc/zpaqd${version}.zip";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
index 4203126e72e5..f7efc0f2b743 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
@@ -22,13 +22,13 @@
 let
   pyStrokeVer = "20121124";
   pyStroke = fetchurl {
-    url = "http://download.fcitx-im.org/data/py_stroke-${pyStrokeVer}.tar.gz";
-    hash = "sha256-jrEoqb+kOVLmfPL87h/RNMb0z9MXvC9sOKYV9etk4kg=";
+    url = "https://download.fcitx-im.org/data/py_stroke-${pyStrokeVer}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
   pyTableVer = "20121124";
   pyTable = fetchurl {
-    url = "http://download.fcitx-im.org/data/py_table-${pyTableVer}.tar.gz";
-    hash = "sha256-QhRqyX3mwT1V+eme2HORX0xmc56cEVMqNFVrrfl5LAQ=";
+    url = "https://download.fcitx-im.org/data/py_table-${pyTableVer}.tar.gz";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 in
 
diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
index 9cd558082699..85e10df6750a 100644
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ b/pkgs/tools/typesetting/tex/tetex/default.nix
@@ -16,13 +16,13 @@ stdenv.mkDerivation rec {
   version = "3.0";
 
   src = fetchurl {
-    url = "http://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-src-${version}.tar.gz";
-    sha256 = "16v44465ipd9yyqri9rgxp6rbgs194k4sh1kckvccvdsnnp7w3ww";
+    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-src-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   texmf = fetchurl {
-    url = "http://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-texmf-${version}.tar.gz";
-    sha256 = "1hj06qvm02a2hx1a67igp45kxlbkczjlg20gr8lbp73l36k8yfvc";
+    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-texmf-${version}.tar.gz";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   buildInputs = [
