From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell package compact is not broken.
Date: Sat, 09 Dec 2023 22:34:26 +0000
Message-ID: <273212.patch.78130cbca849@nixpkgs.nixlore.dev>
In-Reply-To: <273212@nixpkgs.nixlore.dev>
References: <273212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273212/commits/78130cbca849b3c918ad4509deb83d964aafe216
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml     |   1 -
 .../transitive-broken.yaml                    | 138 +-----------------
 .../haskell-modules/hackage-packages.nix      |   1 -
 3 files changed, 1 insertion(+), 139 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 15ebb2945656..01496a9f2967 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -829,7 +829,6 @@ broken-packages:
   - commodities # failure in job https://hydra.nixos.org/build/233239851 at 2023-09-02
   - Compactable # failure in job https://hydra.nixos.org/build/233227285 at 2023-09-02
   - compactable # failure in job https://hydra.nixos.org/build/233228106 at 2023-09-02
-  - compact # failure in job https://hydra.nixos.org/build/233203421 at 2023-09-02
   - compact-list # failure in job https://hydra.nixos.org/build/233241961 at 2023-09-02
   - compact-map # failure in job https://hydra.nixos.org/build/233201665 at 2023-09-02
   - compact-sequences # failure in job https://hydra.nixos.org/build/233208553 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index e4ab07de038e..91a16e99a45c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -6,22 +6,16 @@ dont-distribute-packages:
 
  - 4Blocks
  - AC-Vector-Fancy
- - ADPfusion
- - ADPfusionForest
- - ADPfusionSet
  - AERN-Net
  - AERN-Real
  - AERN-Real-Double
  - AERN-Real-Interval
  - AERN-RnToRm
- - AERN-RnToRm-Plot
  - ASN1
  - AbortT-monadstf
  - AbortT-mtl
  - Advgame
  - Advise-me
- - AlgoRhythm
- - AlignmentAlgorithms
  - AndroidViewHierarchyImporter
  - Annotations
  - ApplePush
@@ -34,31 +28,17 @@ dont-distribute-packages:
  - BerlekampAlgorithm
  - BesselJ
  - BioHMM
- - Biobase
- - BiobaseBlast
  - BiobaseDotP
- - BiobaseENA
  - BiobaseEnsembl
- - BiobaseFR3D
- - BiobaseFasta
  - BiobaseHTTP
- - BiobaseHTTPTools
- - BiobaseInfernal
  - BiobaseMAF
- - BiobaseTrainingData
- - BiobaseTurner
- - BiobaseTypes
- - BiobaseVienna
- - BiobaseXNA
  - BirdPP
  - Bitly
- - BlastHTTP
  - Blobs
  - BlogLiterately-diagrams
  - Bookshelf
  - CBOR
  - CC-delcont-alt
- - CMCompare
  - CPBrainfuck
  - CSPM-FiringRules
  - CSPM-Interpreter
@@ -87,7 +67,6 @@ dont-distribute-packages:
  - DefendTheKing
  - DifferenceLogic
  - DisTract
- - DnaProteinAlignment
  - DocTest
  - DrHylo
  - Dust
@@ -101,7 +80,6 @@ dont-distribute-packages:
  - EsounD
  - EtaMOO
  - Etage-Graph
- - Eternal10Seconds
  - Etherbunny
  - EventSocket
  - FComp
@@ -119,8 +97,6 @@ dont-distribute-packages:
  - Flint2-Examples
  - Flippi
  - ForSyDe
- - Forestry
- - FormalGrammars
  - Foster
  - Frames-dsv
  - Frames-map-reduce
@@ -128,28 +104,19 @@ dont-distribute-packages:
  - GLFW-OGL
  - GLFW-task
  - GPX
- - GPipe-Collada
- - GPipe-Examples
- - GPipe-GLFW
- - GPipe-GLFW4
- - GPipe-TextureLoad
  - GeBoP
  - GenI
  - GenSmsPdu
  - Genbank
- - Gene-CluEDO
- - GenussFold
  - GlomeView
  - GoogleDirections
  - GoogleSB
  - GoogleTranslate
- - GrammarProducts
  - GraphHammer
  - GraphHammer-examples
  - Grow
  - GrowlNotify
  - Gtk2hsGenerics
- - GtkGLTV
  - GtkTV
  - GuiHaskell
  - GuiTV
@@ -185,7 +152,6 @@ dont-distribute-packages:
  - HPhone
  - HPlot
  - HPong
- - HQu
  - HROOT
  - HROOT-graf
  - HROOT-hist
@@ -216,7 +182,6 @@ dont-distribute-packages:
  - Hawk
  - Hayoo
  - Hedi
- - Hieroglyph
  - HiggsSet
  - Hipmunk-Utils
  - HipmunkPlayground
@@ -265,7 +230,6 @@ dont-distribute-packages:
  - LslPlus
  - Lucu
  - Lykah
- - MC-Fold-DP
  - MFlow
  - MIP-glpk
  - MSQueue
@@ -281,14 +245,12 @@ dont-distribute-packages:
  - MonadLab
  - Monaris
  - Monatron-IO
- - Mondrian
  - Monocle
  - MuCheck-HUnit
  - MuCheck-Hspec
  - MuCheck-QuickCheck
  - MuCheck-SmallCheck
  - Munkres-simple
- - MutationOrder
  - NGLess
  - NTRU
  - NXT
@@ -303,7 +265,6 @@ dont-distribute-packages:
  - Nomyx-Rules
  - Nomyx-Web
  - NonEmptyList
- - Nussinov78
  - OnRmt
  - OpenAFP-Utils
  - OpenGLCheck
@@ -330,13 +291,6 @@ dont-distribute-packages:
  - RESTng
  - RJson
  - RMP
- - RNAFold
- - RNAFoldProgs
- - RNAdesign
- - RNAdraw
- - RNAlien
- - RNAwolf
- - Raincat
  - Ranka
  - Rlang-QQ
  - RollingDirectory
@@ -359,7 +313,6 @@ dont-distribute-packages:
  - Shellac-editline
  - Shellac-haskeline
  - Shellac-readline
- - ShortestPathProblems
  - Shpadoinkle
  - Shpadoinkle-backend-pardiff
  - Shpadoinkle-backend-snabbdom
@@ -377,11 +330,9 @@ dont-distribute-packages:
  - SimpleLog
  - SimpleServer
  - Smooth
- - Snusmumrik
  - SoccerFun
  - SoccerFunGL
  - SourceGraph
- - SpacePrivateers
  - SpinCounter
  - StockholmAlignment
  - Strafunski-Sdf2Haskell
@@ -391,7 +342,6 @@ dont-distribute-packages:
  - TastyTLT
  - Taxonomy
  - TaxonomyTools
- - TeaHS
  - TreeCounter
  - Treiber
  - TrieMap
@@ -401,7 +351,6 @@ dont-distribute-packages:
  - URLT
  - UTFTConverter
  - UrlDisp
- - ViennaRNA-extras
  - Vis
  - WEditorBrick
  - WEditorHyphen
@@ -414,7 +363,6 @@ dont-distribute-packages:
  - WebBits-multiplate
  - WebCont
  - Wired
- - WordAlignment
  - WxGeneric
  - XML
  - XMPP
@@ -477,10 +425,6 @@ dont-distribute-packages:
  - algorithmic-composition-overtones
  - alms
  - alpha
- - alsa-gui
- - alsa-pcm-tests
- - alsa-seq-tests
- - alto
  - amazon-emailer-client-snap
  - amby
  - ampersand
@@ -489,7 +433,6 @@ dont-distribute-packages:
  - anatomy
  - animate-example
  - animate-frames
- - animate-preview
  - animate-sdl2
  - annah
  - anonymous-sums-tests
@@ -563,10 +506,6 @@ dont-distribute-packages:
  - autodocodec-openapi3
  - automata
  - autonix-deps-kf5
- - avers
- - avers-api
- - avers-api-docs
- - avers-server
  - aviation-cessna172-diagrams
  - aviation-cessna172-weight-balance
  - aviation-navigation
@@ -614,7 +553,6 @@ dont-distribute-packages:
  - batchd
  - batchd-core
  - batchd-docker
- - batchd-libvirt
  - batching
  - battlenet-yesod
  - battleplace-api
@@ -623,8 +561,6 @@ dont-distribute-packages:
  - bbi
  - bcp47
  - bcp47-orphans
- - bdcs
- - bdcs-api
  - beam-automigrate
  - beam-th
  - beautifHOL
@@ -727,7 +663,6 @@ dont-distribute-packages:
  - butterflies
  - bytable
  - bytehash
- - bytelog
  - bytestring-builder-varword
  - bytestring-read
  - ca
@@ -800,7 +735,6 @@ dont-distribute-packages:
  - cfopu
  - chainweb-mining-client
  - chakra
- - chalkboard-viewer
  - chapelure
  - charade
  - chart-cli
@@ -873,7 +807,6 @@ dont-distribute-packages:
  - clippings
  - cloud-haskell
  - cloud-seeder
- - cloudyfs
  - clr-bindings
  - clr-inline
  - clua
@@ -882,7 +815,6 @@ dont-distribute-packages:
  - clutterhs
  - cmathml3
  - cmptype
- - cmv
  - cnc-spec-compiler
  - co-feldspar
  - cobot-io
@@ -1072,7 +1004,6 @@ dont-distribute-packages:
  - definitive-graphics
  - definitive-parser
  - definitive-reactive
- - definitive-sound
  - deka-tests
  - delaunay
  - delicious
@@ -1100,7 +1031,6 @@ dont-distribute-packages:
  - dfinity-radix-tree
  - dhall-secret
  - dia-functions
- - diagrams-reflex
  - diagrams-wx
  - dialog
  - diff
@@ -1240,7 +1170,6 @@ dont-distribute-packages:
  - ersatz-toysat
  - esotericbot
  - esqueleto-streaming
- - essence-of-live-coding-PortMidi
  - essence-of-live-coding-gloss
  - essence-of-live-coding-gloss-example
  - essence-of-live-coding-pulse
@@ -1260,7 +1189,6 @@ dont-distribute-packages:
  - ethereum-merkle-patricia-db
  - eths-rlp
  - euphoria
- - evdev-streamly
  - event-monad
  - eventful-core
  - eventful-dynamodb
@@ -1270,7 +1198,6 @@ dont-distribute-packages:
  - eventful-sqlite
  - eventful-test-helpers
  - eventloop
- - eventsource-geteventstore-store
  - eventsource-store-specs
  - eventsource-stub-store
  - eventuo11y
@@ -1298,7 +1225,6 @@ dont-distribute-packages:
  - fadno
  - fair
  - falling-turnip
- - fallingblocks
  - family-tree
  - fast-arithmetic
  - fast-bech32
@@ -1399,7 +1325,6 @@ dont-distribute-packages:
  - free-functors
  - free-game
  - free-theorems-seq-webui
- - freekick2
  - freelude
  - freer-converse
  - freer-simple-catching
@@ -1431,11 +1356,9 @@ dont-distribute-packages:
  - functor-combo
  - funflow
  - funflow-nix
- - funion
  - funnyprint
  - funsat
  - fused-effects-squeal
- - fwgl-glfw
  - fwgl-javascript
  - fxpak
  - g2
@@ -1456,10 +1379,7 @@ dont-distribute-packages:
  - geek
  - geek-server
  - gegl
- - gelatin-freetype2
  - gelatin-fruity
- - gelatin-gl
- - gelatin-sdl2
  - gelatin-shaders
  - gemini-textboard
  - gencheck
@@ -1487,7 +1407,6 @@ dont-distribute-packages:
  - ghc_9_8_1
  - ghci-pretty
  - ghcide-bench
- - ghcjs-dom-hello
  - ghcjs-dom-webkit
  - ghcjs-hplay
  - ghcup
@@ -1528,7 +1447,6 @@ dont-distribute-packages:
  - gloss-sodium
  - gltf-loader
  - gmap
- - gmndl
  - gnome-desktop
  - gnomevfs
  - gnss-converters
@@ -1758,9 +1676,7 @@ dont-distribute-packages:
  - grenade
  - greskell
  - greskell-websocket
- - grid-proto
  - gridbounds
- - gridland
  - grisette
  - grisette-monad-coroutine
  - gross
@@ -1773,8 +1689,6 @@ dont-distribute-packages:
  - grpc-etcd-client
  - grpc-haskell
  - grpc-haskell-core
- - gruff
- - gruff-examples
  - gsc-weighting
  - gscholar-rss
  - gsl-random-fu
@@ -1786,9 +1700,7 @@ dont-distribute-packages:
  - gtk2hs-cast-glade
  - gtk2hs-cast-gnomevfs
  - gtk2hs-cast-gtk
- - gtk2hs-cast-gtkglext
  - gtk2hs-cast-gtksourceview2
- - gtkimageview
  - gtkrsync
  - guarded-rewriting
  - guess-combinator
@@ -1828,8 +1740,6 @@ dont-distribute-packages:
  - hakyll-ogmarkup
  - hakyll-shortcut-links
  - halberd
- - halide-JuicyPixels
- - halide-arrayfire
  - hall-symbols
  - halma-gui
  - halma-telegram-bot
@@ -1871,7 +1781,6 @@ dont-distribute-packages:
  - hasherize
  - hashflare
  - hask-home
- - haskanoid
  - haskdeep
  - haskeem
  - haskell-abci
@@ -2051,7 +1960,6 @@ dont-distribute-packages:
  - hierarchical-spectral-clustering
  - highjson-swagger
  - highjson-th
- - himpy
  - hinduce-classifier
  - hinduce-classifier-decisiontree
  - hinduce-examples
@@ -2109,7 +2017,6 @@ dont-distribute-packages:
  - hoppy-std
  - hotswap
  - hp2any-graph
- - hp2any-manager
  - hpaco
  - hpaco-lib
  - hpage
@@ -2191,7 +2098,6 @@ dont-distribute-packages:
  - http-client-rustls
  - http-enumerator
  - http-exchange
- - http-exchange-instantiations
  - http-io-streams
  - http-response-decoder
  - http2-client-exe
@@ -2307,7 +2213,6 @@ dont-distribute-packages:
  - ipc
  - ipld-cid
  - ipprint
- - iptadmin
  - irc-fun-bot
  - irc-fun-client
  - irc-fun-color
@@ -2359,7 +2264,6 @@ dont-distribute-packages:
  - jordan-servant-openapi
  - jordan-servant-server
  - jot
- - jsaddle-hello
  - jsc
  - jsmw
  - json-ast-json-encoder
@@ -2389,7 +2293,6 @@ dont-distribute-packages:
  - kafka-device-joystick
  - kafka-device-leap
  - kafka-device-spacenav
- - kafka-device-vrpn
  - kaleidoscope
  - kansas-lava
  - kansas-lava-cores
@@ -2412,9 +2315,6 @@ dont-distribute-packages:
  - keera-hails-reactive-wx
  - keera-hails-reactive-yampa
  - keera-hails-reactivelenses
- - keera-posture
- - keid-resource-gltf
- - keid-ui-dearimgui
  - kerry
  - kevin
  - key-vault
@@ -2497,7 +2397,6 @@ dont-distribute-packages:
  - legion-discovery
  - legion-discovery-client
  - legion-extra
- - leksah
  - leksah-server
  - lens-accelerate
  - lens-utils
@@ -2552,14 +2451,12 @@ dont-distribute-packages:
  - listenbrainz-client
  - liszt
  - lit
- - live-sequencer
  - llvm
  - llvm-analysis
  - llvm-base-types
  - llvm-base-util
  - llvm-data-interop
  - llvm-dsl
- - llvm-extension
  - llvm-extra
  - llvm-general
  - llvm-general-quote
@@ -2589,7 +2486,6 @@ dont-distribute-packages:
  - lol-tests
  - lol-typing
  - loli
- - longshot
  - loop-effin
  - lorentz
  - lostcities
@@ -2602,7 +2498,6 @@ dont-distribute-packages:
  - lucid-colonnade
  - lucienne
  - lui
- - luminance-samples
  - lvish
  - lz4-conduit
  - lzma-enumerator
@@ -2622,14 +2517,12 @@ dont-distribute-packages:
  - majority
  - make-package
  - manatee
- - manatee-all
  - manatee-anything
  - manatee-browser
  - manatee-core
  - manatee-curl
  - manatee-editor
  - manatee-filemanager
- - manatee-imageviewer
  - manatee-ircclient
  - manatee-mplayer
  - manatee-pdfviewer
@@ -2677,7 +2570,6 @@ dont-distribute-packages:
  - metronome
  - micro-gateway
  - microformats2-types
- - midimory
  - mig
  - mig-client
  - mig-extra
@@ -2688,8 +2580,6 @@ dont-distribute-packages:
  - minecraft-data
  - minesweeper
  - mini-egison
- - minilight
- - minilight-lua
  - minimung
  - minioperational
  - minirotate
@@ -2724,8 +2614,6 @@ dont-distribute-packages:
  - monarch
  - monetdb-mapi
  - mongrel2-handler
- - monky
- - monomer-flatpak-example
  - monte-carlo
  - moo
  - moo-nad
@@ -2745,8 +2633,6 @@ dont-distribute-packages:
  - mprover
  - mps
  - mptcp
- - mptcp-pm
- - mptcpanalyzer
  - msgpack-aeson
  - msgpack-arbitrary
  - msgpack-binary
@@ -2803,7 +2689,6 @@ dont-distribute-packages:
  - mxnet-dataiter
  - mxnet-examples
  - mxnet-nn
- - myTestlll
  - mysnapsession
  - mysnapsession-example
  - mysql-haskell-nem
@@ -2847,7 +2732,6 @@ dont-distribute-packages:
  - network-rpca
  - network-stream
  - network-topic-models
- - network-unexceptional
  - network-uri-json
  - network-websocket
  - neural
@@ -2889,13 +2773,11 @@ dont-distribute-packages:
  - numhask-test
  - nyan
  - nymphaea
- - nyx-game
  - oath
  - oauth2-jwt-bearer
  - obd
  - obdd
  - oberon0
- - obj
  - objectid
  - objective
  - ochan
@@ -2903,7 +2785,6 @@ dont-distribute-packages:
  - octane
  - octohat
  - octopus
- - oculus
  - odd-jobs
  - off-simple
  - ogma-cli
@@ -3037,7 +2918,6 @@ dont-distribute-packages:
  - pianola
  - pier
  - pine
- - ping
  - pinpon
  - pipe-enumerator
  - pipes-attoparsec-streaming
@@ -3055,7 +2935,6 @@ dont-distribute-packages:
  - pipes-p2p-examples
  - pisigma
  - pitchtrack
- - piyo
  - pkgtreediff
  - planet-mitchell
  - playlists-http
@@ -3071,8 +2950,6 @@ dont-distribute-packages:
  - polh-lexicon
  - polydata
  - polysemy-RandomFu
- - polysemy-account
- - polysemy-account-api
  - polysemy-chronos
  - polysemy-conc
  - polysemy-db
@@ -3182,7 +3059,6 @@ dont-distribute-packages:
  - push-notify-ccs
  - push-notify-general
  - puzzle-draw-cmdline
- - pvd
  - qd-vec
  - qhs
  - qhull
@@ -3287,14 +3163,11 @@ dont-distribute-packages:
  - refh
  - reflex-animation
  - reflex-backend-wai
- - reflex-dom-colonnade
  - reflex-dynamic-containers
  - reflex-gadt-api
  - reflex-ghci
  - reflex-gloss-scene
- - reflex-libtelnet
  - reflex-localize
- - reflex-localize-dom
  - reflex-monad-auth
  - reflex-potatoes
  - reflex-process
@@ -3696,13 +3569,11 @@ dont-distribute-packages:
  - snumber
  - sock2stream
  - socket-io
- - sockets
  - socketson
  - solga-swagger
  - solr
  - souffle-dsl
  - source-code-server
- - spade
  - sparkle
  - sparrow
  - sparsebit
@@ -3753,7 +3624,6 @@ dont-distribute-packages:
  - stackage-upload
  - stackage2nix
  - stackctl
- - starrover2
  - stateful-mtl
  - static-closure
  - statistics-dirichlet
@@ -3799,9 +3669,7 @@ dont-distribute-packages:
  - sunroof-examples
  - sunroof-server
  - supercollider-ht
- - supercollider-midi
  - superconstraints
- - supernova
  - sv
  - sv-cassava
  - sv-svfactor
@@ -3809,7 +3677,6 @@ dont-distribute-packages:
  - svgone
  - swapper
  - sweet-egison
- - switch
  - syb-with-class-instances-text
  - sydtest-amqp
  - sydtest-webdriver-screenshot
@@ -3832,7 +3699,6 @@ dont-distribute-packages:
  - syntaxnet-haskell
  - synthesizer-llvm
  - sys-process
- - systemd-api
  - systemstats
  - t3-client
  - ta
@@ -3866,7 +3732,6 @@ dont-distribute-packages:
  - tateti-tateti
  - tbox
  - tccli
- - tcod-haskell
  - tdd-util
  - techlab
  - telegram-bot
@@ -3949,7 +3814,6 @@ dont-distribute-packages:
  - trasa-client
  - trasa-extra
  - trasa-form
- - trasa-reflex
  - trasa-server
  - trasa-th
  - traversal-template
@@ -3982,7 +3846,6 @@ dont-distribute-packages:
  - twidge
  - twilight-stm
  - twill
- - twirl
  - twitter-enumerator
  - txt
  - type-assertions
@@ -4159,6 +4022,7 @@ dont-distribute-packages:
  - webgear-openapi
  - webgear-server
  - webify
+ - webkitgtk3-javascriptcore
  - webserver
  - websockets-rpc
  - websockets-simple
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1019774a50e7..a0afdab98ab8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -69026,7 +69026,6 @@ self: {
        description = "Non-GC'd, contiguous storage for immutable data structures";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "compact-list" = callPackage
