From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/54] haskellPackages: unbreak various packages
Date: Mon, 05 May 2025 12:40:38 +0000
Message-ID: <404362.patch.b96d781847f3@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/b96d781847f39645f15ed5f1792d8aefe970abf9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was generated with scripts/unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     |   7 -
 .../transitive-broken.yaml                    |  80 +-----
 .../haskell-modules/hackage-packages.nix      | 267 ++++++------------
 3 files changed, 102 insertions(+), 252 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 533f1e99c532..1dfd4600a341 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1977,7 +1977,6 @@ broken-packages:
   - gemini-server # failure in job https://hydra.nixos.org/build/295093453 at 2025-04-22
   - gemmula-altera # failure in job https://hydra.nixos.org/build/252721416 at 2024-03-16
   - gemstone # failure in job https://hydra.nixos.org/build/233202246 at 2023-09-02
-  - genai-lib # failure in job https://hydra.nixos.org/build/295093478 at 2025-04-22
   - gender # failure in job https://hydra.nixos.org/build/233235712 at 2023-09-02
   - genders # failure in job https://hydra.nixos.org/build/233238566 at 2023-09-02
   - general-prelude # failure in job https://hydra.nixos.org/build/233248628 at 2023-09-02
@@ -2016,7 +2015,6 @@ broken-packages:
   - gentlemark # failure in job https://hydra.nixos.org/build/233202158 at 2023-09-02
   - genvalidity-appendful # failure in job https://hydra.nixos.org/build/295093519 at 2025-04-22
   - genvalidity-mergeful # failure in job https://hydra.nixos.org/build/295093508 at 2025-04-22
-  - genvalidity-network-uri # failure in job https://hydra.nixos.org/build/295454526 at 2025-05-02
   - geocode-google # failure in job https://hydra.nixos.org/build/233191594 at 2023-09-02
   - GeocoderOpenCage # failure in job https://hydra.nixos.org/build/233214852 at 2023-09-02
   - geodetic-types # failure in job https://hydra.nixos.org/build/233209496 at 2023-09-02
@@ -5336,7 +5334,6 @@ broken-packages:
   - scotty-resource # failure in job https://hydra.nixos.org/build/233258457 at 2023-09-02
   - scotty-rest # failure in job https://hydra.nixos.org/build/233209040 at 2023-09-02
   - scotty-session # failure in job https://hydra.nixos.org/build/233258736 at 2023-09-02
-  - scotty-tls # failure in job https://hydra.nixos.org/build/233250916 at 2023-09-02
   - scotty-utils # failure in job https://hydra.nixos.org/build/252727834 at 2024-03-16
   - scotty-view # failure in job https://hydra.nixos.org/build/233245343 at 2023-09-02
   - scrapbook-core # failure in job https://hydra.nixos.org/build/233222406 at 2023-09-02
@@ -5447,8 +5444,6 @@ broken-packages:
   - servant-streaming # failure in job https://hydra.nixos.org/build/233215168 at 2023-09-02
   - servant-streamly # failure in job https://hydra.nixos.org/build/233231404 at 2023-09-02
   - servant-subscriber # failure in job https://hydra.nixos.org/build/295096905 at 2025-04-22
-  - servant-swagger-ui-jensoleg # failure in job https://hydra.nixos.org/build/295096896 at 2025-04-22
-  - servant-swagger-ui-redoc # failure in job https://hydra.nixos.org/build/295096893 at 2025-04-22
   - servant-to-elm # failure in job https://hydra.nixos.org/build/253681347 at 2024-03-31
   - servant-tracing # failure in job https://hydra.nixos.org/build/233229308 at 2023-09-02
   - servant-typed-error # failure in job https://hydra.nixos.org/build/252727241 at 2024-03-16
@@ -5545,7 +5540,6 @@ broken-packages:
   - simple-css # failure in job https://hydra.nixos.org/build/233244675 at 2023-09-02
   - simple-download # failure in job https://hydra.nixos.org/build/233227569 at 2023-09-02
   - simple-effects # failure in job https://hydra.nixos.org/build/233246128 at 2023-09-02
-  - simple-enumeration # failure in job https://hydra.nixos.org/build/295096986 at 2025-04-22
   - simple-eval # failure in job https://hydra.nixos.org/build/233227793 at 2023-09-02
   - simple-form # failure in job https://hydra.nixos.org/build/233243669 at 2023-09-02
   - simple-genetic-algorithm # failure in job https://hydra.nixos.org/build/233200097 at 2023-09-02
@@ -6703,7 +6697,6 @@ broken-packages:
   - wide-word-instances # failure in job https://hydra.nixos.org/build/233253084 at 2023-09-02
   - wikicfp-scraper # failure in job https://hydra.nixos.org/build/233198432 at 2023-09-02
   - WikimediaParser # failure in job https://hydra.nixos.org/build/233242393 at 2023-09-02
-  - wild-bind-indicator # bounds issues relating to gtk https://hydra.nixos.org/build/295428436
   - willow # failure in job https://hydra.nixos.org/build/233215807 at 2023-09-02
   - windns # failure in job https://hydra.nixos.org/build/233242724 at 2023-09-02
   - winerror # failure in job https://hydra.nixos.org/build/233196100 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index b51451dac65e..2f3a6e33dcd8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -23,9 +23,6 @@ dont-distribute-packages:
  - adhoc-network
  - adict
  - adp-multi-monadiccp
- - ADPfusion
- - ADPfusionForest
- - ADPfusionSet
  - Advgame
  - Advise-me
  - AERN-Net
@@ -55,14 +52,11 @@ dont-distribute-packages:
  - algorithmic-composition-complex
  - algorithmic-composition-frequency-shift
  - algorithmic-composition-overtones
- - AlignmentAlgorithms
  - alloy-proxy-fd
  - alms
  - alpha
- - alsa-gui
  - alsa-pcm-tests
  - alsa-seq-tests
- - alto
  - amazon-emailer-client-snap
  - amby
  - ampersand
@@ -149,10 +143,6 @@ dont-distribute-packages:
  - authoring
  - AutoForms
  - autonix-deps-kf5
- - avers
- - avers-api
- - avers-api-docs
- - avers-server
  - aviation-cessna172-diagrams
  - aviation-cessna172-weight-balance
  - aviation-navigation
@@ -239,22 +229,10 @@ dont-distribute-packages:
  - binembed-example
  - bioace
  - bioalign
- - Biobase
- - BiobaseBlast
  - BiobaseDotP
- - BiobaseENA
  - BiobaseEnsembl
- - BiobaseFasta
- - BiobaseFR3D
  - BiobaseHTTP
- - BiobaseHTTPTools
- - BiobaseInfernal
  - BiobaseMAF
- - BiobaseTrainingData
- - BiobaseTurner
- - BiobaseTypes
- - BiobaseVienna
- - BiobaseXNA
  - biofasta
  - biofastq
  - BioHMM
@@ -284,7 +262,6 @@ dont-distribute-packages:
  - bittorrent
  - bla
  - blakesum-demo
- - BlastHTTP
  - blastxml
  - blatex
  - blaze-builder-enumerator
@@ -356,7 +333,6 @@ dont-distribute-packages:
  - calculator
  - caldims
  - call
- - camfort
  - campfire
  - canadian-income-tax
  - canteven-http
@@ -470,7 +446,6 @@ dont-distribute-packages:
  - clod
  - cloud-haskell
  - cloud-seeder
- - cloudyfs
  - clr-bindings
  - clr-inline
  - clua
@@ -479,9 +454,7 @@ dont-distribute-packages:
  - clustertools
  - clutterhs
  - cmathml3
- - CMCompare
  - cmptype
- - cmv
  - cnc-spec-compiler
  - co-feldspar
  - Coadjute
@@ -693,7 +666,6 @@ dont-distribute-packages:
  - definitive-graphics
  - definitive-parser
  - definitive-reactive
- - definitive-sound
  - deka-tests
  - delicious
  - delimited-text
@@ -722,7 +694,6 @@ dont-distribute-packages:
  - dhall-secret
  - dia-functions
  - diagrams-html5
- - diagrams-reflex
  - diagrams-wx
  - dialog
  - diff
@@ -754,7 +725,6 @@ dont-distribute-packages:
  - dmenu-pmount
  - dmenu-search
  - DMuCheck
- - DnaProteinAlignment
  - dnf-repo
  - dobutokO-poetry
  - dobutokO-poetry-general
@@ -985,8 +955,6 @@ dont-distribute-packages:
  - foldl-transduce-attoparsec
  - follower
  - foo
- - Forestry
- - FormalGrammars
  - format
  - format-status
  - formlets
@@ -1042,7 +1010,6 @@ dont-distribute-packages:
  - functor-monad
  - funflow
  - funflow-nix
- - funion
  - funsat
  - fwgl-glfw
  - g2
@@ -1069,7 +1036,6 @@ dont-distribute-packages:
  - gemini-textboard
  - Genbank
  - gencheck
- - Gene-CluEDO
  - generic-accessors
  - generic-override-aeson
  - generic-xml
@@ -1081,7 +1047,6 @@ dont-distribute-packages:
  - geni-util
  - geniconvert
  - geniserver
- - GenussFold
  - geodetic
  - geolite-csv
  - getemx
@@ -1168,7 +1133,6 @@ dont-distribute-packages:
  - grab-form
  - graflog
  - grammar-combinators
- - GrammarProducts
  - grapefruit-examples
  - grapefruit-frp
  - grapefruit-records
@@ -1236,7 +1200,6 @@ dont-distribute-packages:
  - h3spec
  - habit
  - hablo
- - hablog
  - Hach
  - hack-contrib
  - hack-contrib-press
@@ -1264,8 +1227,6 @@ dont-distribute-packages:
  - hakyll-ogmarkup
  - hakyll-shortcut-links
  - halberd
- - halide-arrayfire
- - halide-JuicyPixels
  - hall-symbols
  - halma-gui
  - halma-telegram-bot
@@ -1594,7 +1555,6 @@ dont-distribute-packages:
  - hps-cairo
  - hpython
  - hq
- - HQu
  - hranker
  - HRay
  - hreq-client
@@ -1812,6 +1772,7 @@ dont-distribute-packages:
  - irc-fun-client
  - irc-fun-color
  - irc-fun-messages
+ - iri-orphans
  - ironforge
  - isevaluated
  - ismtp
@@ -1893,7 +1854,6 @@ dont-distribute-packages:
  - kafka-device-joystick
  - kafka-device-leap
  - kafka-device-spacenav
- - kafka-device-vrpn
  - kaleidoscope
  - kansas-lava
  - kansas-lava-cores
@@ -1917,11 +1877,6 @@ dont-distribute-packages:
  - keera-hails-reactive-yampa
  - keera-hails-reactivelenses
  - keera-posture
- - keid-core
- - keid-frp-banana
- - keid-geometry
- - keid-resource-gltf
- - keid-sound-openal
  - kerry
  - kevin
  - key-vault
@@ -2069,7 +2024,6 @@ dont-distribute-packages:
  - ListT
  - liszt
  - lit
- - live-sequencer
  - llvm
  - llvm-analysis
  - llvm-base-types
@@ -2183,7 +2137,6 @@ dont-distribute-packages:
  - maxent
  - maxent-learner-hw-gui
  - maxsharing
- - MC-Fold-DP
  - mcmc-samplers
  - mDNSResponder-client
  - medea
@@ -2211,7 +2164,6 @@ dont-distribute-packages:
  - micro-gateway
  - microformats2-types
  - MicrosoftTranslator
- - midimory
  - mig-server
  - mighttpd
  - migrant-hdbc
@@ -2342,7 +2294,6 @@ dont-distribute-packages:
  - musicbrainz-email
  - musicxml2
  - mutable-iter
- - MutationOrder
  - mute-unmute
  - mvclient
  - mwc-random-monad
@@ -2442,7 +2393,6 @@ dont-distribute-packages:
  - numhask-hedgehog
  - numhask-range
  - numhask-test
- - Nussinov78
  - nyan
  - nyan-interpolation
  - nyan-interpolation-simple
@@ -2467,6 +2417,7 @@ dont-distribute-packages:
  - ogma-language-fret-cs
  - ogma-language-fret-reqs
  - ois-input-manager
+ - ollama-holes-plugin
  - olwrapper
  - om-kubernetes
  - one-time-password
@@ -2842,12 +2793,9 @@ dont-distribute-packages:
  - refh
  - reflex-animation
  - reflex-backend-wai
- - reflex-dom-colonnade
  - reflex-ghci
  - reflex-gloss-scene
- - reflex-libtelnet
  - reflex-localize
- - reflex-localize-dom
  - reflex-monad-auth
  - reflex-process
  - reform-blaze
@@ -2932,12 +2880,6 @@ dont-distribute-packages:
  - rlwe-challenges
  - rmonad
  - RMP
- - RNAdesign
- - RNAdraw
- - RNAFold
- - RNAFoldProgs
- - RNAlien
- - RNAwolf
  - rncryptor
  - rob
  - robot
@@ -3134,7 +3076,6 @@ dont-distribute-packages:
  - shine-varying
  - short-vec
  - short-vec-lens
- - ShortestPathProblems
  - showdown
  - Shpadoinkle-backend-pardiff
  - Shpadoinkle-backend-snabbdom
@@ -3205,7 +3146,6 @@ dont-distribute-packages:
  - snap-utils
  - snaplet-actionlog
  - snaplet-auth-acid
- - snaplet-customauth
  - snaplet-fay
  - snaplet-hasql
  - snaplet-haxl
@@ -3234,7 +3174,6 @@ dont-distribute-packages:
  - snowflake-core
  - snowflake-server
  - snumber
- - Snusmumrik
  - soap-openssl
  - soap-tls
  - SoccerFun
@@ -3272,6 +3211,7 @@ dont-distribute-packages:
  - sql-simple-pool
  - sql-simple-postgresql
  - sql-simple-sqlite
+ - sqlc-hs
  - sqlcli-odbc
  - sqlite-simple-interpolate
  - sqlite-simple-typed
@@ -3341,9 +3281,7 @@ dont-distribute-packages:
  - sunroof-examples
  - sunroof-server
  - supercollider-ht
- - supercollider-midi
  - superconstraints
- - supernova
  - supply-chain
  - supply-next
  - sv
@@ -3436,6 +3374,10 @@ dont-distribute-packages:
  - th-instances
  - theoremquest-client
  - thimk
+ - thrift-compiler
+ - thrift-haxl
+ - thrift-http
+ - thrift-lib
  - thumbnail-polish
  - tic-tac-toe
  - tickle
@@ -3463,6 +3405,7 @@ dont-distribute-packages:
  - toboggan
  - todos
  - toktok
+ - toml-reader_0_3_0_0
  - tomlcheck
  - tonatona
  - tonatona-google-server-api
@@ -3491,7 +3434,6 @@ dont-distribute-packages:
  - trasa-client
  - trasa-extra
  - trasa-form
- - trasa-reflex
  - trasa-server
  - trasa-th
  - traversal-template
@@ -3525,7 +3467,6 @@ dont-distribute-packages:
  - twidge
  - twilight-stm
  - twill
- - twirl
  - twitter-enumerator
  - txt
  - type-assertions
@@ -3639,7 +3580,6 @@ dont-distribute-packages:
  - vectortiles
  - venzone
  - verdict-json
- - verifiable-expressions
  - verismith
  - versioning-servant
  - vertexenum
@@ -3647,7 +3587,6 @@ dont-distribute-packages:
  - vformat-aeson
  - vformat-time
  - vfr-waypoints
- - ViennaRNA-extras
  - vigilance
  - vimeta
  - vinyl-operational
@@ -3722,7 +3661,6 @@ dont-distribute-packages:
  - wikimusic-api-spec
  - wikimusic-ssr
  - wikipedia4epub
- - wild-bind-task-x11
  - windowslive
  - winery
  - winio
@@ -3735,7 +3673,6 @@ dont-distribute-packages:
  - wobsurv
  - wolf
  - word
- - WordAlignment
  - workflow-extra
  - workflow-pure
  - workflow-types
@@ -3818,7 +3755,6 @@ dont-distribute-packages:
  - yesod-articles
  - yesod-auth-ldap
  - yesod-auth-lti13
- - yesod-auth-simple
  - yesod-colonnade
  - yesod-continuations
  - yesod-examples
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 730eea714f4f..5225f7decc5a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -512,7 +512,6 @@ self: {
       ];
       description = "Efficient, high-level dynamic programming";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -577,7 +576,6 @@ self: {
       ];
       description = "Dynamic programming on tree and forest structures";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -641,7 +639,6 @@ self: {
       ];
       description = "Dynamic programming for Set data structures";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -1110,7 +1107,7 @@ self: {
       ];
       description = "A binding to a part of the ANSI escape code for the console";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { };
 
@@ -1853,7 +1850,6 @@ self: {
       ];
       description = "Collection of alignment algorithms";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3232,7 +3228,6 @@ self: {
       ];
       description = "Base library for bioinformatics";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3310,7 +3305,6 @@ self: {
       ];
       description = "BLAST-related tools";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3394,7 +3388,6 @@ self: {
       ];
       description = "European Nucleotide Archive data";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3466,7 +3459,6 @@ self: {
       ];
       description = "Importer for FR3D resources";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3544,7 +3536,6 @@ self: {
       ];
       description = "streaming FASTA parser";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "fastaextract";
     }
   ) { };
@@ -3627,7 +3618,6 @@ self: {
       ];
       description = "Tools to query Bioinformatics HTTP services e.g. Entrez, Ensembl.";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -3748,7 +3738,6 @@ self: {
       ];
       description = "Infernal data structures and tools";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "cmsearchFilter";
     }
   ) { };
@@ -3876,7 +3865,6 @@ self: {
       executableHaskellDepends = [ cmdargs ];
       description = "RNA folding training data";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "MkTrainingData";
     }
   ) { };
@@ -3919,7 +3907,6 @@ self: {
       ];
       description = "Import Turner RNA parameters";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -4035,7 +4022,6 @@ self: {
       ];
       description = "Collection of types for bioinformatics";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -4063,7 +4049,6 @@ self: {
       ];
       description = "Import Vienna energy parameters";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -4214,7 +4199,6 @@ self: {
       ];
       description = "Efficient RNA/DNA/Protein Primary/Secondary Structure";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "SubOptDistance";
     }
   ) { };
@@ -4490,7 +4474,6 @@ self: {
       ];
       description = "Libary to interface with the NCBI blast REST interface";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -5325,7 +5308,6 @@ self: {
       executableHaskellDepends = [ cmdargs ];
       description = "Infernal covariance model comparison";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "CMCompare";
     }
   ) { };
@@ -10468,7 +10450,7 @@ self: {
       librarySystemDepends = [ dsound ];
       description = "Partial binding to the Microsoft DirectSound API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { dsound = null; };
 
@@ -10717,7 +10699,6 @@ self: {
       ];
       description = "Frameshift-aware alignment of protein sequences with DNA sequences";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "DnaProteinAlignment";
     }
   ) { };
@@ -13920,7 +13901,6 @@ self: {
       ];
       description = "Comparison of trees and forests";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -14014,7 +13994,6 @@ self: {
       ];
       description = "(Context-free) grammars in formal language theory";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -15881,7 +15860,6 @@ self: {
       ];
       description = "Hox gene clustering";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "GeneCluEDO";
     }
   ) { };
@@ -15987,7 +15965,6 @@ self: {
       ];
       description = "MCFGs for Genus-1 RNA Pseudoknots";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "GenussFold";
     }
   ) { };
@@ -16622,7 +16599,6 @@ self: {
       testHaskellDepends = [ base ];
       description = "Grammar products and higher-dimensional grammars";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -17988,7 +17964,7 @@ self: {
       '';
       description = "HFuse is a binding for the Linux FUSE library";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) fuse; };
 
@@ -19808,8 +19784,7 @@ self: {
       ];
       description = "quantitative finance library";
       license = lib.licenses.mit;
-      platforms = lib.platforms.x86;
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = lib.platforms.x86;
     }
   ) { inherit (pkgs) gsl; };
 
@@ -28729,7 +28704,6 @@ self: {
       ];
       description = "Folding algorithm based on nucleotide cyclic motifs";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "MCFoldDP";
     }
   ) { };
@@ -30987,7 +30961,6 @@ self: {
       ];
       description = "Most likely order of mutation events in RNA";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "MutationOrder";
     }
   ) { };
@@ -32735,7 +32708,6 @@ self: {
       ];
       description = "Nussinov78 using the ADPfusion library";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "Nussinov78";
     }
   ) { };
@@ -33903,7 +33875,7 @@ self: {
       ];
       description = "Efficient ordered (by popcount) enumeration of bits";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -36838,7 +36810,6 @@ self: {
       ];
       description = "RNA secondary structure prediction";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -36882,7 +36853,6 @@ self: {
       ];
       description = "RNA secondary structure folding";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -36952,7 +36922,6 @@ self: {
       ];
       description = "Multi-target RNA sequence design";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "RNAdesign";
     }
   ) { };
@@ -36995,7 +36964,6 @@ self: {
       executableHaskellDepends = [ cmdargs ];
       description = "Draw RNA secondary structures";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "RNAdotplot";
     }
   ) { };
@@ -37103,7 +37071,6 @@ self: {
       ];
       description = "Unsupervized construction of RNA family models";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -37151,7 +37118,6 @@ self: {
       ];
       description = "RNA folding with non-canonical basepairs and base-triplets";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -40475,7 +40441,6 @@ self: {
       ];
       description = "grammars for TSP and SHP";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -41707,7 +41672,6 @@ self: {
       executableToolDepends = [ cpphs ];
       description = "E-library directory based on FUSE virtual file system";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { inherit (pkgs) zip; };
 
@@ -45165,7 +45129,7 @@ self: {
       ];
       description = "A simple interface to shadow passwords (aka, shadow.h)";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -45646,7 +45610,6 @@ self: {
       ];
       description = "ViennaRNA v2 extensions";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -45843,7 +45806,7 @@ self: {
       ];
       description = "Bindings to the VulkanMemoryAllocator library";
       license = lib.licenses.bsd3;
-      badPlatforms = [
+      platforms = [
         "i686-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -47058,7 +47021,6 @@ self: {
       ];
       description = "Bigram word pair alignments";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "WordAlign";
     }
   ) { };
@@ -60017,7 +59979,6 @@ self: {
       ];
       description = "Some simple interactive programs for sending MIDI control messages via ALSA";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -60076,7 +60037,7 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "Bindings to the ALSA simple mixer API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) alsa-lib; };
 
@@ -60112,7 +60073,7 @@ self: {
       libraryPkgconfigDepends = [ alsa-lib ];
       description = "Binding to the ALSA Library API (PCM audio)";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { inherit (pkgs) alsa-lib; };
@@ -60177,7 +60138,7 @@ self: {
       libraryPkgconfigDepends = [ alsa-lib ];
       description = "Binding to the ALSA Library API (MIDI sequencer)";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { inherit (pkgs) alsa-lib; };
@@ -60396,7 +60357,6 @@ self: {
       ];
       description = "Implement a menu experience fit for web users";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "alto";
     }
   ) { };
@@ -90837,7 +90797,6 @@ self: {
       ];
       description = "Server-side implementation of the Avers storage model";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -90873,7 +90832,6 @@ self: {
       ];
       description = "Types describing the core and extended Avers APIs";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -90913,7 +90871,6 @@ self: {
       ];
       description = "Swagger documentation for the Avers API";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -90975,7 +90932,6 @@ self: {
       ];
       description = "Server implementation of the Avers API";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -96338,7 +96294,7 @@ self: {
       ];
       description = "Create status bar menus for macOS from executables";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       mainProgram = "barbly";
     }
   ) { };
@@ -105050,7 +105006,7 @@ self: {
       ];
       description = "parport bindings";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -109230,7 +109186,7 @@ self: {
       ];
       description = "BLAKE3 hashing algorithm";
       license = lib.licenses.asl20;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -117134,7 +117090,7 @@ self: {
       ];
       description = "Bindings to the btrfs API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -119986,7 +119942,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Patch byte-representable data in a bytestream";
       license = lib.licenses.mit;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "bytepatch";
       maintainers = [ lib.maintainers.raehik ];
@@ -128133,7 +128089,6 @@ self: {
       description = "CamFort - Cambridge Fortran infrastructure";
       license = lib.licenses.asl20;
       badPlatforms = [ "aarch64-linux" ];
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "camfort";
     }
   ) { inherit (pkgs) flint; };
@@ -144964,7 +144919,6 @@ self: {
       ];
       description = "A cloud in the file system";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "cloudyfs";
     }
   ) { };
@@ -146341,7 +146295,6 @@ self: {
       ];
       description = "Detailed visualization of CMs, HMMs and their comparisions";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -164778,7 +164731,7 @@ self: {
       ];
       description = "Binding for the cpuid machine instruction on x86 compatible processors";
       license = lib.licenses.gpl2Only;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -164858,7 +164811,7 @@ self: {
       testPkgconfigDepends = [ python3 ];
       description = "Bindings for libpython";
       license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
       maintainers = [ lib.maintainers.sheepforce ];
     }
   ) { inherit (pkgs) python3; };
@@ -165969,7 +165922,7 @@ self: {
       ];
       description = "crc32c";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -173554,7 +173507,7 @@ self: {
           ];
           description = "A raw binding for the directX 11";
           license = lib.licenses.mit;
-          platforms = lib.platforms.windows;
+          badPlatforms = lib.platforms.windows;
         }
       )
       {
@@ -184324,7 +184277,6 @@ self: {
       ];
       description = "A definitive package to handle sound and play it back";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -191505,7 +191457,6 @@ self: {
       ];
       description = "reflex backend for diagrams drawing EDSL";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -205164,7 +205115,7 @@ self: {
       ];
       description = "Backend for a binding to the Microsoft DirectX 9 API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { };
 
@@ -205188,7 +205139,7 @@ self: {
       librarySystemDepends = [ d3d9 ];
       description = "A binding to the Microsoft DirectX 9 API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { d3d9 = null; };
 
@@ -205214,7 +205165,7 @@ self: {
       librarySystemDepends = [ d3dx9 ];
       description = "A binding to the Microsoft DirectX 9 D3DX API";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { d3dx9 = null; };
 
@@ -216310,7 +216261,7 @@ self: {
       ];
       description = "Test framework with virtual network using Linux namespaces";
       license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       mainProgram = "erebos-tester";
     }
   ) { };
@@ -219514,7 +219465,7 @@ self: {
       ];
       description = "Bindings to libevdev";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) libevdev; };
 
@@ -219552,7 +219503,7 @@ self: {
       ];
       description = "Bridge for working with evdev and streamly";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -246970,7 +246921,6 @@ self: {
       ];
       description = "A unioning file-system using HFuse";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "funion";
     }
   ) { };
@@ -251183,8 +251133,6 @@ self: {
       ];
       description = "A library for interacting with various generative AI LLMs";
       license = lib.licenses.isc;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -254242,8 +254190,6 @@ self: {
       ];
       description = "GenValidity support for URI";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -255405,7 +255351,7 @@ self: {
       ];
       description = "Geometry and matrix manipulation";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -255427,7 +255373,7 @@ self: {
       ];
       description = "Geometry and matrix manipulation";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -261286,7 +261232,7 @@ self: {
       sha256 = "1cff0sgcwdas30dgxg9mdab5rk0s1v2qkkb9cr47dl3d5wmc4add";
       description = "base library for GHCJS";
       license = lib.licenses.mit;
-      platforms = [ "javascript-ghcjs" ];
+      badPlatforms = [ "javascript-ghcjs" ];
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -261418,7 +261364,7 @@ self: {
       sha256 = "1k62w5czg544ias8q2kvhp8qnlafzisgx1p0gq8d2kh662w99kcg";
       description = "DOM library using JSFFI and GHCJS";
       license = lib.licenses.mit;
-      platforms = [ "javascript-ghcjs" ];
+      badPlatforms = [ "javascript-ghcjs" ];
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -264441,7 +264387,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk3 ];
       description = "GtkosxApplication bindings";
       license = lib.licenses.lgpl21Only;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk3; };
 
@@ -285523,7 +285469,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk2 ];
       description = "Bindings for the Gtk/OS X integration library";
       license = lib.licenses.lgpl21Only;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk2; };
 
@@ -286153,7 +286099,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk3 ];
       description = "Bindings for the Gtk/OS X integration library";
       license = lib.licenses.lgpl21Only;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk3; };
 
@@ -288574,7 +288520,6 @@ self: {
       ];
       description = "A blog system";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hablog";
     }
   ) { };
@@ -293725,8 +293670,7 @@ self: {
       ];
       description = "Integration between Halide and JuicyPixels";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -293755,7 +293699,6 @@ self: {
       ];
       description = "Integration between Halide and ArrayFire";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -293816,7 +293759,7 @@ self: {
       ];
       description = "Haskell bindings to Halide";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -313355,7 +313298,7 @@ self: {
       ];
       description = "A command line tool to compute BLAKE3 hashes";
       license = lib.licenses.agpl3Only;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
       mainProgram = "hb3sum";
     }
   ) { };
@@ -337724,7 +337667,7 @@ self: {
       ];
       description = "DirectSound extension (Windows) for the Hommage sound library";
       license = "GPL";
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { };
 
@@ -341548,7 +341491,7 @@ self: {
       librarySystemDepends = [ papi ];
       description = "Binding for the PAPI library";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -346661,7 +346604,7 @@ self: {
       ];
       description = "Data.HashTable.Class instance definition for Data.HashTable.ST.Swiss";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86_64;
+      badPlatforms = lib.platforms.x86_64;
     }
   ) { };
 
@@ -350765,7 +350708,7 @@ self: {
           libraryPkgconfigDepends = [ gsl ];
           description = "Signal processing and EEG data analysis";
           license = lib.licenses.bsd3;
-          platforms = lib.platforms.x86;
+          badPlatforms = lib.platforms.x86;
         }
       )
       {
@@ -362134,7 +362077,7 @@ self: {
       ];
       description = "harmonic analyser and tuner for musical instruments";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "htune";
       broken = true;
@@ -366289,7 +366232,7 @@ self: {
       ];
       description = "Primitive support for bit manipulation";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "hw-prim-bits-exe";
       broken = true;
@@ -377674,7 +377617,7 @@ self: {
       ];
       description = "Inline some Assembly in ur Haskell!";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -383773,6 +383716,7 @@ self: {
       ];
       description = "Orphan instances for iri";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -390115,7 +390059,7 @@ self: {
       sha256 = "1icj9cll7ifrharpngwhzgfyxixckd6viwk94f8wmqbf4yyyfsmv";
       description = "Interface for JavaScript that works with GHCJS and GHC";
       license = lib.licenses.mit;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -394949,7 +394893,6 @@ self: {
       ];
       description = "VRPN events via a Kafka message broker";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "kafka-device-vrpn";
     }
   ) { };
@@ -397891,8 +397834,7 @@ self: {
       ];
       description = "Core parts of Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -397926,8 +397868,7 @@ self: {
       ];
       description = "Reactive Banana integration for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -397957,8 +397898,7 @@ self: {
       ];
       description = "Geometry primitives for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -398015,7 +397955,7 @@ self: {
       ];
       description = "Basic rendering programs for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
+      badPlatforms = [ "x86_64-linux" ];
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -398051,8 +397991,7 @@ self: {
       ];
       description = "GLTF loader for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -398080,8 +398019,7 @@ self: {
       ];
       description = "OpenAL sound system for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -398125,7 +398063,7 @@ self: {
       ];
       description = "DearImGui elements for Keid engine";
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
+      badPlatforms = [ "x86_64-linux" ];
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -401068,7 +401006,7 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "A binding to the kqueue event library";
       license = lib.licenses.bsd3;
-      platforms =
+      badPlatforms =
         lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
     }
   ) { };
@@ -414553,7 +414491,7 @@ self: {
       ];
       description = "A Haskell binding for libfuse-3.x";
       license = lib.licenses.mit;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -420230,7 +420168,7 @@ self: {
       ];
       description = "Bindings to Linux evdev input device interface";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -420254,7 +420192,7 @@ self: {
       ];
       description = "Retrieve file fragmentation information under Linux";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420301,7 +420239,7 @@ self: {
       ];
       description = "Thinner binding to the Linux Kernel's inotify interface";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420344,7 +420282,7 @@ self: {
       ];
       description = "Mount and unmount filesystems";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420366,7 +420304,7 @@ self: {
       ];
       description = "Work with linux namespaces: create new or enter existing ones";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -420389,7 +420327,7 @@ self: {
       ];
       description = "Work with linux namespaces: create new or enter existing ones";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
@@ -422753,7 +422691,6 @@ self: {
       ];
       description = "Live coding of MIDI music";
       license = "GPL";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -430832,7 +430769,7 @@ self: {
       ];
       description = "High level Haskell bindings to LXC (Linux containers)";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -441846,7 +441783,7 @@ self: {
       ];
       description = "Open temporary anonymous Linux file handles";
       license = lib.licenses.asl20;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -445255,7 +445192,7 @@ self: {
       ];
       description = "Convert between datatypes of the midi and the alsa packages";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { };
@@ -445442,7 +445379,6 @@ self: {
       ];
       description = "A Memory-like (Concentration, Pairs, ...) game for tones";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "midimory";
     }
   ) { };
@@ -445475,7 +445411,7 @@ self: {
       ];
       description = "A control midi surface";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "midisurface";
       broken = true;
@@ -448519,7 +448455,7 @@ self: {
       ];
       description = "Miso state transition logger";
       license = lib.licenses.bsd3;
-      platforms = [ "javascript-ghcjs" ];
+      badPlatforms = [ "javascript-ghcjs" ];
     }
   ) { };
 
@@ -448533,7 +448469,7 @@ self: {
       isExecutable = true;
       description = "A tasty Haskell front-end web framework";
       license = lib.licenses.bsd3;
-      platforms = [ "javascript-ghcjs" ];
+      badPlatforms = [ "javascript-ghcjs" ];
     }
   ) { };
 
@@ -486189,6 +486125,7 @@ self: {
       ];
       description = "A typed-hole plugin that uses LLMs to generate valid hole-fits";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -556169,7 +556106,7 @@ self: {
       ];
       description = "An alternate implementation of push-pull FRP";
       license = "GPL";
-      platforms = lib.platforms.windows;
+      badPlatforms = lib.platforms.windows;
     }
   ) { };
 
@@ -560108,7 +560045,6 @@ self: {
       ];
       description = "Use colonnade with reflex-dom";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -561055,8 +560991,7 @@ self: {
       ];
       description = "Reflex bindings for libtelnet";
       license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.linux;
-      hydraPlatforms = lib.platforms.none;
+      badPlatforms = lib.platforms.linux;
     }
   ) { };
 
@@ -561117,7 +561052,6 @@ self: {
       description = "Helper widgets for reflex-localize";
       license = lib.licenses.mit;
       badPlatforms = [ "aarch64-linux" ] ++ lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -583603,7 +583537,7 @@ self: {
       ];
       description = "Generates unique passwords for various websites from a single password";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
       mainProgram = "scat";
     }
   ) { };
@@ -585892,8 +585826,6 @@ self: {
       ];
       description = "TLS for Scotty";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -586503,7 +586435,7 @@ self: {
       ];
       description = "Stronger password hashing via sequential memory-hard functions";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -590586,7 +590518,7 @@ self: {
       ];
       description = "Sequence Alignment";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.x86;
+      badPlatforms = lib.platforms.x86;
     }
   ) { };
 
@@ -598525,8 +598457,6 @@ self: {
       ];
       description = "Servant swagger ui: Jens-Ole Graulund theme";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -598558,8 +598488,6 @@ self: {
       ];
       description = "Servant swagger ui: ReDoc theme";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -607487,8 +607415,6 @@ self: {
       ];
       description = "Finite or countably infinite sequences of values";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -616935,7 +616861,6 @@ self: {
       ];
       description = "Alternate authentication snaplet";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -625589,6 +625514,7 @@ self: {
       doHaddock = false;
       description = "Generate type-safe Haskell code from SQL via https://github.com/sqlc-dev/sqlc.";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "sqlc-hs";
     }
   ) { };
@@ -634779,7 +634705,7 @@ self: {
       ];
       description = "Programmatically edit MIDI event streams via ALSA";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.linux;
+      badPlatforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -642381,7 +642307,6 @@ self: {
       ];
       description = "Demonstrate how to control SuperCollider via ALSA-MIDI";
       license = "GPL";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -642620,7 +642545,6 @@ self: {
       ];
       description = "Apache Pulsar client for Haskell";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -648227,7 +648151,7 @@ self: {
       ];
       description = "Control synthesizer effects via ALSA/MIDI";
       license = lib.licenses.gpl3Only;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { };
@@ -650283,7 +650207,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A desktop bar similar to xmobar, but with more GUI";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
       mainProgram = "taffybar";
       maintainers = [ lib.maintainers.rvl ];
     }
@@ -660113,7 +660037,7 @@ self: {
           ];
           description = "Terminal emulator configurable in Haskell";
           license = lib.licenses.bsd3;
-          badPlatforms = lib.platforms.darwin;
+          platforms = lib.platforms.darwin;
           mainProgram = "termonad";
           maintainers = [ lib.maintainers.cdepillabout ];
         }
@@ -667930,6 +667854,7 @@ self: {
       ];
       description = "A compiler from the Thrift Interface Definition Language (IDL) to Haskell";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "thrift-compiler";
     }
   ) { };
@@ -667964,6 +667889,7 @@ self: {
       ];
       description = "Support for using Haxl with Thrift services";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -668051,6 +667977,7 @@ self: {
       doHaddock = false;
       description = "Support for Thrift-over-HTTP server and client";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -668152,6 +668079,7 @@ self: {
       doHaddock = false;
       description = "Libraries for Haskell Thrift";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -674537,7 +674465,7 @@ self: {
           ];
           description = "FFI bindings to libtokyotyrant";
           license = lib.licenses.bsd3;
-          badPlatforms = lib.platforms.darwin;
+          platforms = lib.platforms.darwin;
           hydraPlatforms = lib.platforms.none;
           broken = true;
         }
@@ -678783,7 +678711,6 @@ self: {
       ];
       description = "Reactive Type Safe Routing";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -683875,8 +683802,7 @@ self: {
       ];
       description = "Simple 2D Game Engine";
       license = lib.licenses.zlib;
-      badPlatforms = lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
+      platforms = lib.platforms.darwin;
       mainProgram = "example";
     }
   ) { };
@@ -702532,8 +702458,7 @@ self: {
       ];
       description = "An intermediate language for Hoare logic style verification";
       license = lib.licenses.asl20;
-      badPlatforms = [ "aarch64-linux" ];
-      hydraPlatforms = lib.platforms.none;
+      platforms = [ "aarch64-linux" ];
     }
   ) { };
 
@@ -705320,7 +705245,7 @@ self: {
           ];
           description = "Bindings to VRPN";
           license = lib.licenses.mit;
-          badPlatforms = lib.platforms.darwin;
+          platforms = lib.platforms.darwin;
           mainProgram = "test-vrpn";
         }
       )
@@ -705905,7 +705830,7 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Bindings to the Vulkan graphics API";
       license = lib.licenses.bsd3;
-      badPlatforms = [
+      platforms = [
         "i686-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -705982,7 +705907,7 @@ self: {
       ];
       description = "Utils for the vulkan package";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -715630,7 +715555,7 @@ self: {
       libraryPkgconfigDepends = [ webkitgtk_4_0 ];
       description = "JavaScriptCore FFI from webkitgtk";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) webkitgtk_4_0; };
 
@@ -718517,8 +718442,6 @@ self: {
       ];
       description = "Graphical indicator for WildBind";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -718547,7 +718470,6 @@ self: {
       testHaskellDepends = [ base ];
       description = "Task to install and export everything you need to use WildBind in X11";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -719142,7 +719064,7 @@ self: {
       executableHaskellDepends = [ base ];
       description = "Access GPIO pins on Raspberry Pi via wiringPi library";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "aarch64-darwin" ];
+      platforms = [ "aarch64-darwin" ];
     }
   ) { };
 
@@ -724207,7 +724129,7 @@ self: {
       ];
       description = "Haskell extended file attributes interface";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) attr; };
 
@@ -724824,7 +724746,7 @@ self: {
       executableSystemDepends = [ xgboost ];
       description = "XGBoost library for Haskell";
       license = lib.licenses.mit;
-      badPlatforms = [
+      platforms = [
         "aarch64-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -727800,7 +727722,7 @@ self: {
           ];
           description = "A Minimalistic Text Based Status Bar";
           license = lib.licenses.bsd3;
-          badPlatforms = lib.platforms.darwin;
+          platforms = lib.platforms.darwin;
           mainProgram = "xmobar";
         }
       )
@@ -728205,7 +728127,7 @@ self: {
       ];
       description = "Third party extensions for xmonad with wacky dependencies";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.slotThe ];
     }
   ) { };
@@ -728360,7 +728282,7 @@ self: {
       ];
       description = "XMonad volume controls";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -728497,7 +728419,7 @@ self: {
       doHaddock = false;
       description = "Text-based notification server for XMobar";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -734225,7 +734147,6 @@ self: {
       description = "Traditional email/pass auth for Yesod";
       license = lib.licenses.bsd3;
       platforms = lib.platforms.x86;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "yesod-auth-simple-test";
     }
   ) { };
