From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.http-io-streams: 0.1.6.3 -> 0.1.6.4
Date: Sun, 28 Jan 2024 06:14:36 +0000
Message-ID: <284439.patch.bbb03a6b3c7f@nixpkgs.nixlore.dev>
In-Reply-To: <284439@nixpkgs.nixlore.dev>
References: <284439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284439/commits/bbb03a6b3c7f867059874c2bdf9a48409a2bbbb6
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/pin.json               |   8 +-
 .../configuration-hackage2nix/stackage.yaml   |   2 +-
 .../transitive-broken.yaml                    |  57 +-
 .../haskell-modules/hackage-packages.nix      | 789 +++++++++++++-----
 4 files changed, 603 insertions(+), 253 deletions(-)

diff --git a/pkgs/data/misc/hackage/pin.json b/pkgs/data/misc/hackage/pin.json
index 5f468619cf86..9f6c1aa78c9c 100644
--- a/pkgs/data/misc/hackage/pin.json
+++ b/pkgs/data/misc/hackage/pin.json
@@ -1,6 +1,6 @@
 {
-  "commit": "1f2de5321c2808d95d3e7b6f9b3077ff8257183b",
-  "url": "https://github.com/commercialhaskell/all-cabal-hashes/archive/1f2de5321c2808d95d3e7b6f9b3077ff8257183b.tar.gz",
-  "sha256": "1ym38pqba9bc59yxswcnpy7dc9l0rvmyd6chh2kla31qmf8h8dbl",
-  "msg": "Update from Hackage at 2024-01-22T13:31:17Z"
+  "commit": "4c95dc9df2f852b0a70cd37e015cc42f0e53e0fc",
+  "url": "https://github.com/commercialhaskell/all-cabal-hashes/archive/4c95dc9df2f852b0a70cd37e015cc42f0e53e0fc.tar.gz",
+  "sha256": "1xc2d5yc4px93bjaxabil60llgdcchj8zygw08bqqz3ihbl3pjwq",
+  "msg": "Update from Hackage at 2024-01-28T04:35:55Z"
 }
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
index 0a0f21f09753..0dae0dd9fcfe 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
@@ -1536,7 +1536,7 @@ default-package-overrides:
   - http-directory ==0.1.10
   - http-download ==0.2.1.0
   - httpd-shed ==0.4.1.1
-  - http-io-streams ==0.1.6.3
+  - http-io-streams ==0.1.6.4
   - http-link-header ==1.2.1
   - http-media ==0.8.1.1
   - http-query ==0.1.3
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index c7c93427714b..9484ebab0dbd 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -324,7 +324,6 @@ dont-distribute-packages:
  - Pup-Events
  - Pup-Events-Demo
  - Quelea
- - QuickPlot
  - RESTng
  - RJson
  - RMP
@@ -480,11 +479,9 @@ dont-distribute-packages:
  - alsa-pcm-tests
  - alsa-seq-tests
  - alto
- - amazon-emailer-client-snap
  - amby
  - ampersand
  - amqp-streamly
- - analyze-client
  - anatomy
  - animate-example
  - animate-frames
@@ -982,7 +979,7 @@ dont-distribute-packages:
  - cqrs-test
  - cqrs-testkit
  - crackNum
- - crackNum_3_5
+ - crackNum_3_6
  - craft
  - craftwerk-cairo
  - craftwerk-gtk
@@ -1010,6 +1007,7 @@ dont-distribute-packages:
  - curryer-rpc
  - cv-combinators
  - cypher
+ - dahdit-midi
  - dahdit-network
  - dahdit-test
  - daino
@@ -1098,13 +1096,13 @@ dont-distribute-packages:
  - dfinity-radix-tree
  - dhall-secret
  - dia-functions
+ - diagrams-reflex
  - diagrams-wx
  - dialog
  - diff
  - difference-monoid
  - differential
  - digestive-foundation-lucid
- - digestive-functors-heist
  - digestive-functors-hsp
  - dimensional-tf
  - dimensions
@@ -1361,7 +1359,6 @@ dont-distribute-packages:
  - fluent-logger
  - fluent-logger-conduit
  - fmt-for-rio
- - fn-extra
  - foldable1
  - foldl-transduce-attoparsec
  - follower
@@ -1795,7 +1792,6 @@ dont-distribute-packages:
  - hack2-handler-happstack-server
  - hack2-handler-mongrel2-http
  - hack2-handler-snap-server
- - hackage-cli
  - hackage2twitter
  - hackmanager
  - haddock
@@ -1832,7 +1828,6 @@ dont-distribute-packages:
  - happstack-fay
  - happstack-fay-ajax
  - happstack-foundation
- - happstack-heist
  - happstack-helpers
  - happstack-ixset
  - happstack-plugins
@@ -1986,9 +1981,6 @@ dont-distribute-packages:
  - hedis-pile
  - heftia
  - heftia-effects
- - heist-aeson
- - heist-async
- - heist-extra
  - helic
  - helics
  - helics-wai
@@ -2139,7 +2131,6 @@ dont-distribute-packages:
  - hspec-pg-transact
  - hspec-setup
  - hspec-shouldbe
- - hspec-snap
  - hspecVariant
  - hsprocess
  - hsql-mysql
@@ -2168,7 +2159,6 @@ dont-distribute-packages:
  - http-enumerator
  - http-exchange
  - http-exchange-instantiations
- - http-io-streams
  - http-response-decoder
  - http2-client-exe
  - http2-client-grpc
@@ -2775,8 +2765,6 @@ dont-distribute-packages:
  - mxnet-examples
  - mxnet-nn
  - myTestlll
- - mysnapsession
- - mysnapsession-example
  - mysql-haskell-nem
  - mysql-haskell-openssl
  - mysql-simple-typed
@@ -3244,12 +3232,14 @@ dont-distribute-packages:
  - refh
  - reflex-animation
  - reflex-backend-wai
+ - reflex-dom-colonnade
  - reflex-dynamic-containers
  - reflex-gadt-api
  - reflex-ghci
  - reflex-gloss-scene
  - reflex-libtelnet
  - reflex-localize
+ - reflex-localize-dom
  - reflex-monad-auth
  - reflex-potatoes
  - reflex-process
@@ -3494,7 +3484,6 @@ dont-distribute-packages:
  - servant-reason
  - servant-serialization
  - servant-server-namedargs
- - servant-snap
  - servant-streaming-client
  - servant-streaming-docs
  - servant-streaming-server
@@ -3504,8 +3493,6 @@ dont-distribute-packages:
  - servant-zeppelin-client
  - servant-zeppelin-server
  - servant-zeppelin-swagger
- - serversession-frontend-snap
- - ses-html-snaplet
  - sessiontypes-distributed
  - sgf
  - sgrep
@@ -3570,56 +3557,24 @@ dont-distribute-packages:
  - smtlib2-quickcheck
  - smtlib2-timing
  - smtp2mta
- - snap
- - snap-auth-cli
  - snap-elm
- - snap-error-collector
  - snap-extras
- - snap-routes
- - snap-testing
- - snap-utils
- - snap-web-routes
- - snaplet-acid-state
  - snaplet-actionlog
- - snaplet-amqp
- - snaplet-auth-acid
- - snaplet-coffee
- - snaplet-css-min
  - snaplet-customauth
- - snaplet-environments
  - snaplet-fay
- - snaplet-ghcjs
  - snaplet-hasql
  - snaplet-haxl
  - snaplet-hdbc
- - snaplet-hslogger
- - snaplet-i18n
- - snaplet-influxdb
  - snaplet-lss
- - snaplet-mandrill
  - snaplet-mongoDB
- - snaplet-mongodb-minimalistic
- - snaplet-mysql-simple
  - snaplet-oauth
- - snaplet-persistent
- - snaplet-postgresql-simple
  - snaplet-postmark
- - snaplet-purescript
- - snaplet-recaptcha
- - snaplet-redis
  - snaplet-redson
  - snaplet-rest
  - snaplet-riak
- - snaplet-sass
- - snaplet-scoped-session
  - snaplet-sedna
- - snaplet-ses-html
- - snaplet-sqlite-simple
- - snaplet-sqlite-simple-jwt-auth
  - snaplet-stripe
  - snaplet-tasks
- - snaplet-typed-sessions
- - snaplet-wordpress
  - snappy-iteratee
  - sndfile-enumerators
  - sneakyterm
@@ -3879,6 +3834,7 @@ dont-distribute-packages:
  - trasa-client
  - trasa-extra
  - trasa-form
+ - trasa-reflex
  - trasa-server
  - trasa-th
  - traversal-template
@@ -4071,7 +4027,6 @@ dont-distribute-packages:
  - wavesurfer
  - wavy
  - weatherhs
- - web-fpco
  - web-mongrel2
  - web-routes-regular
  - web-routing
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d93e4366195f..70b39fe5d719 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -6322,8 +6322,8 @@ self: {
      }:
      mkDerivation {
        pname = "FiniteCategories";
-       version = "0.6.0.1";
-       sha256 = "12r1wi86n3mbsryzhnkkkrgj7s5yi8sgqhs9qs0jky1rxrpk4kgh";
+       version = "0.6.2.0";
+       sha256 = "079psx3kz2hvxrj9r95mlbmm7d89gw66x07cjvb6j98zmq8nwxqs";
        libraryHaskellDepends = [
          base containers directory filepath random text WeakSets
        ];
@@ -17457,7 +17457,6 @@ self: {
        ];
        description = "Quick and easy data visualization with Haskell";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "Quickson" = callPackage
@@ -26455,6 +26454,23 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "aeson-possible" = callPackage
+    ({ mkDerivation, aeson, base, QuickCheck, tasty, tasty-hunit
+     , tasty-quickcheck, tasty-quickcheck-laws
+     }:
+     mkDerivation {
+       pname = "aeson-possible";
+       version = "0.1.0.0";
+       sha256 = "0m360yvah04d7wi9g50r4bg7g3m86z47l7x09dk2rbdzwfzdzn15";
+       libraryHaskellDepends = [ aeson base ];
+       testHaskellDepends = [
+         aeson base QuickCheck tasty tasty-hunit tasty-quickcheck
+         tasty-quickcheck-laws
+       ];
+       description = "Possible values for aeson";
+       license = lib.licenses.bsd3;
+     }) {};
+
   "aeson-prefix" = callPackage
     ({ mkDerivation, aeson, base, bytestring, hspec, mtl, text
      , unordered-containers, vector
@@ -28889,7 +28905,6 @@ self: {
        ];
        description = "Client library for amazon-emailer daemon";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "amazon-products" = callPackage
@@ -35359,7 +35374,6 @@ self: {
        ];
        description = "Client for analyze service";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "anansi" = callPackage
@@ -45976,8 +45990,8 @@ self: {
      }:
      mkDerivation {
        pname = "beam-automigrate";
-       version = "0.1.5.0";
-       sha256 = "1qxb2qi1dbri47sh1scbak0fipk9bipfi96qx3vhrz97cd6imbzb";
+       version = "0.1.6.0";
+       sha256 = "09pq0i3zb68ad20qznvf4kqf3y3zz0pjfi84g87rxay6y4sj6vi1";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -67005,6 +67019,23 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "code-conjure_0_5_8" = callPackage
+    ({ mkDerivation, base, express, leancheck, speculate
+     , template-haskell
+     }:
+     mkDerivation {
+       pname = "code-conjure";
+       version = "0.5.8";
+       sha256 = "00gc0fi6aavga32f1mzsr77sb7c9p3gchimz6mrj6fns0bm04ngc";
+       libraryHaskellDepends = [
+         base express leancheck speculate template-haskell
+       ];
+       testHaskellDepends = [ base express leancheck speculate ];
+       description = "synthesize Haskell functions out of partial definitions";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "code-page" = callPackage
     ({ mkDerivation, base }:
      mkDerivation {
@@ -75291,14 +75322,14 @@ self: {
        mainProgram = "crackNum";
      }) {};
 
-  "crackNum_3_5" = callPackage
+  "crackNum_3_6" = callPackage
     ({ mkDerivation, base, directory, filepath, libBF, process, sbv
      , tasty, tasty-golden
      }:
      mkDerivation {
        pname = "crackNum";
-       version = "3.5";
-       sha256 = "0kf80ddyxcwpzp2ha2fdla2fdv1caw3gmiiz50qhyh562r83w63g";
+       version = "3.6";
+       sha256 = "1rnjqc4jphxsh6ax1qhlw6hg4za6wkp28a9r4s5cj7dwva585f2g";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
@@ -78804,14 +78835,37 @@ self: {
        broken = true;
      }) {};
 
+  "dahdit-midi" = callPackage
+    ({ mkDerivation, base, bytestring, containers, dahdit, dahdit-test
+     , data-sword, daytripper, directory, falsify, filepath, hashable
+     , nanotime, newtype, primitive, tasty, text, vector
+     }:
+     mkDerivation {
+       pname = "dahdit-midi";
+       version = "0.5.2";
+       sha256 = "1v3p2rfhfncs7cj824p6mnwy3w8v3vqbcr8jl345x38hgr132dpj";
+       libraryHaskellDepends = [
+         base bytestring containers dahdit data-sword hashable nanotime
+         newtype primitive text vector
+       ];
+       testHaskellDepends = [
+         base bytestring containers dahdit dahdit-test data-sword daytripper
+         directory falsify filepath hashable nanotime newtype primitive
+         tasty text vector
+       ];
+       description = "MIDI and OSC parsing/printing with dahdit";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "dahdit-network" = callPackage
     ({ mkDerivation, async, base, bytestring, dahdit, network
      , resourcet, stm, tasty, tasty-hunit, unliftio-core
      }:
      mkDerivation {
        pname = "dahdit-network";
-       version = "0.5.1";
-       sha256 = "07nlr7319lh5l7k6xgar6by8swc617vxikx5rr6phrm8j2qvyrrn";
+       version = "0.5.2";
+       sha256 = "0gsz67y6r02l69jakfiwd7607d6alf0bzhm9binabxqc2h9n439g";
        libraryHaskellDepends = [
          base bytestring dahdit network resourcet unliftio-core
        ];
@@ -86059,6 +86113,8 @@ self: {
        pname = "diagrams-contrib";
        version = "1.4.5.1";
        sha256 = "0whp2p9m7pcb2sgyr8rvhf518f18w5i0vxziganw7qj6ijn9kdyb";
+       revision = "1";
+       editedCabalFile = "08bqpgqcsbiqq1zc07sy6n5k5nyhf63hsrds759fqbr6hb9zwxsx";
        libraryHaskellDepends = [
          base circle-packing colour containers cubicbezier data-default
          data-default-class diagrams-core diagrams-lib diagrams-solve
@@ -86119,8 +86175,8 @@ self: {
        pname = "diagrams-graphviz";
        version = "1.4.1.1";
        sha256 = "0lscrxd682jvyrl5bj4dxp7593qwyis01sl0p4jm2jfn335wdq40";
-       revision = "4";
-       editedCabalFile = "0gkj1l3vhyn0haphk8f89qc1ibgxlyprh2jw9yi1m0wmd3whwif4";
+       revision = "5";
+       editedCabalFile = "11kl8sgm3g722wqf734adh5lkhrbpm9cryj19g7zipjg9lgns9q6";
        libraryHaskellDepends = [
          base containers diagrams-lib fgl graphviz split
        ];
@@ -86404,6 +86460,7 @@ self: {
        ];
        description = "reflex backend for diagrams drawing EDSL";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "diagrams-rubiks-cube" = callPackage
@@ -87117,7 +87174,6 @@ self: {
        ];
        description = "Heist frontend for the digestive-functors library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "digestive-functors-hsp" = callPackage
@@ -87432,26 +87488,26 @@ self: {
 
   "diohsc" = callPackage
     ({ mkDerivation, asn1-encoding, asn1-types, base, bytestring
-     , containers, cryptonite, data-default-class, directory
+     , containers, crypton, crypton-x509, crypton-x509-store
+     , crypton-x509-validation, data-default-class, directory
      , drunken-bishop, exceptions, filepath, hashable, haskeline
      , hourglass, iconv, memory, mime, mtl, network, network-simple
      , network-uri, parsec, pem, process, regex-compat, rset, safe
-     , temporary, terminal-size, text, tls, transformers, unix, x509
-     , x509-store, x509-validation
+     , temporary, terminal-size, text, tls, transformers, unix
      }:
      mkDerivation {
        pname = "diohsc";
-       version = "0.1.14.5";
-       sha256 = "1xfn2n2mzxs9r2p7gprqv8r1rmpvafjlc2hww48c87ldlfknw0yq";
+       version = "0.1.14.6";
+       sha256 = "00856rbgk7xq6mq1q58ibzbbkag6jh3zqvyzapjw6baj83gd4br3";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
-         asn1-encoding asn1-types base bytestring containers cryptonite
+         asn1-encoding asn1-types base bytestring containers crypton
+         crypton-x509 crypton-x509-store crypton-x509-validation
          data-default-class directory drunken-bishop exceptions filepath
          hashable haskeline hourglass iconv memory mime mtl network
          network-simple network-uri parsec pem process regex-compat rset
-         safe temporary terminal-size text tls transformers unix x509
-         x509-store x509-validation
+         safe temporary terminal-size text tls transformers unix
        ];
        description = "Gemini client";
        license = lib.licenses.gpl3Only;
@@ -87651,6 +87707,23 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "direct-sqlite_2_3_29" = callPackage
+    ({ mkDerivation, base, base16-bytestring, bytestring, directory
+     , HUnit, temporary, text
+     }:
+     mkDerivation {
+       pname = "direct-sqlite";
+       version = "2.3.29";
+       sha256 = "1byhnk4jcv83iw7rqw48p8xk6s2dfs1dh6ibwwzkc9m9lwwcwajz";
+       libraryHaskellDepends = [ base bytestring text ];
+       testHaskellDepends = [
+         base base16-bytestring bytestring directory HUnit temporary text
+       ];
+       description = "Low-level binding to SQLite3. Includes UTF8 and BLOB support.";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "directed-cubical" = callPackage
     ({ mkDerivation, base, bytestring, containers, deepseq, hashable
      , parallel, QuickCheck, unordered-containers, vector
@@ -87684,14 +87757,12 @@ self: {
        hydraPlatforms = lib.platforms.none;
      }) {};
 
-  "directory_1_3_8_2" = callPackage
+  "directory_1_3_8_3" = callPackage
     ({ mkDerivation, base, filepath, time, unix }:
      mkDerivation {
        pname = "directory";
-       version = "1.3.8.2";
-       sha256 = "1zx0833zdalz131vwr7vckara0plm16mb86ilpj3mvd5yyvrwzkp";
-       revision = "1";
-       editedCabalFile = "1i79rp4bk3b566ckqmrxb51ljawr2fb5vplylyg67gnkiw7fk76q";
+       version = "1.3.8.3";
+       sha256 = "1hzn11nairaj1n20znhgnsg43cxl2l1cqb55gixq0bkkkj2ygl6b";
        libraryHaskellDepends = [ base filepath time unix ];
        testHaskellDepends = [ base filepath time unix ];
        description = "Platform-agnostic library for filesystem operations";
@@ -97319,8 +97390,8 @@ self: {
        pname = "env-guard";
        version = "0.2";
        sha256 = "0chgskm1893i17b7r704wh44b7wh0ig2jz7y43vznhnmchrc80al";
-       revision = "3";
-       editedCabalFile = "177rw9yax3wfix0pirc9lz8kn2pjp8q4fiidvkj48l4ybcq0zisk";
+       revision = "4";
+       editedCabalFile = "0fax8g5n9hjaifvf20cszgb513ak9777d816cz50hlwfj114rjds";
        libraryHaskellDepends = [ base ];
        testHaskellDepends = [ base doctest ];
        description = "Conditionally running IO actions based on environment variables";
@@ -97606,6 +97677,30 @@ self: {
        mainProgram = "epub-metadata-example";
      }) {};
 
+  "epub-metadata_5_4" = callPackage
+    ({ mkDerivation, base, bytestring, containers, directory, filepath
+     , HUnit, hxt, mtl, regex-compat, utf8-string, zip-archive
+     }:
+     mkDerivation {
+       pname = "epub-metadata";
+       version = "5.4";
+       sha256 = "1djpa5720s06bla1cadmqp59r5m632mayhcv5aiw4249xcj8s9a2";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         base bytestring containers directory filepath hxt mtl regex-compat
+         utf8-string zip-archive
+       ];
+       executableHaskellDepends = [ base mtl ];
+       testHaskellDepends = [
+         base containers directory filepath HUnit mtl zip-archive
+       ];
+       description = "Library for parsing epub document metadata";
+       license = lib.licenses.isc;
+       hydraPlatforms = lib.platforms.none;
+       mainProgram = "epub-metadata-example";
+     }) {};
+
   "epub-tools" = callPackage
     ({ mkDerivation, base, bytestring, containers, directory
      , epub-metadata, filepath, HUnit, mtl, parsec, process
@@ -97613,8 +97708,8 @@ self: {
      }:
      mkDerivation {
        pname = "epub-tools";
-       version = "3.1";
-       sha256 = "10xzdj59axw2bxv4zanx5ykrbaj6vrs90dp4fycywv7mz0jd2r63";
+       version = "3.2";
+       sha256 = "1ncg2yaw23lqk68ilpks8c3a42hgwqzv0dfgp0p0lz7fxb870dkw";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
@@ -99776,8 +99871,8 @@ self: {
      }:
      mkDerivation {
        pname = "eventuo11y-batteries";
-       version = "0.4.0.1";
-       sha256 = "1516005y2qjybil094scnv27446fbm588yhb95n7h2sqbdx183ff";
+       version = "0.4.0.2";
+       sha256 = "13si3mph88swf6hbz8sldsvazm2ckvbhk95wr117n8rw784r6ydg";
        libraryHaskellDepends = [
          aeson base binary bytestring case-insensitive containers eventuo11y
          eventuo11y-json general-allocate http-media http-types
@@ -99806,8 +99901,8 @@ self: {
      }:
      mkDerivation {
        pname = "eventuo11y-json";
-       version = "0.3.0.2";
-       sha256 = "1q60hb7zaa3gifbsf1d7zl1bclz21ysmb3g1ww5xz4hr5fy03ksi";
+       version = "0.3.0.3";
+       sha256 = "0qdza7fdwxifls9w4s5ihsygxksaxc45q6365hz96vwg7j6bc19x";
        libraryHaskellDepends = [
          aeson base bytestring eventuo11y eventuo11y-dsl template-haskell
          text time uuid
@@ -101147,6 +101242,20 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "express_1_0_14" = callPackage
+    ({ mkDerivation, base, leancheck, template-haskell }:
+     mkDerivation {
+       pname = "express";
+       version = "1.0.14";
+       sha256 = "0ys5ahams2j6q41gz4wxh97pwjdqv8c1i3hd7ygz8xkz8j794g4y";
+       libraryHaskellDepends = [ base template-haskell ];
+       testHaskellDepends = [ base leancheck ];
+       benchmarkHaskellDepends = [ base leancheck ];
+       description = "Dynamically-typed expressions involving function application and variables";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "expression-parser" = callPackage
     ({ mkDerivation, base }:
      mkDerivation {
@@ -104844,21 +104953,22 @@ self: {
        broken = true;
      }) {};
 
-  "filepath_1_5_0_0" = callPackage
-    ({ mkDerivation, base, bytestring, deepseq, exceptions, os-string
-     , QuickCheck, quickcheck-classes-base, tasty-bench
+  "filepath_1_5_2_0" = callPackage
+    ({ mkDerivation, base, bytestring, deepseq, exceptions
+     , generic-deriving, generic-random, os-string, QuickCheck
+     , quickcheck-classes-base, tasty, tasty-bench, tasty-quickcheck
      , template-haskell
      }:
      mkDerivation {
        pname = "filepath";
-       version = "1.5.0.0";
-       sha256 = "05v49dln4ya56xlgjx6kp43xn163yg52v4ayp8fc8m74j7bkm2bp";
+       version = "1.5.2.0";
+       sha256 = "19vq749100f1nfjn9cpw99wx392x6rf439ly5lm965w5zas6sq6j";
        libraryHaskellDepends = [
          base bytestring deepseq exceptions os-string template-haskell
        ];
        testHaskellDepends = [
-         base bytestring deepseq os-string QuickCheck
-         quickcheck-classes-base
+         base bytestring deepseq generic-deriving generic-random os-string
+         QuickCheck quickcheck-classes-base tasty tasty-quickcheck
        ];
        benchmarkHaskellDepends = [
          base bytestring deepseq os-string tasty-bench
@@ -107614,7 +107724,6 @@ self: {
        ];
        description = "Extras for Fn, a functional web framework";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fnmatch" = callPackage
@@ -108169,8 +108278,8 @@ self: {
        pname = "force-layout";
        version = "0.4.0.6";
        sha256 = "17956k3mab2xhrmfy7fj5gh08h43yjlsryi5acjhnkmin5arhwpp";
-       revision = "11";
-       editedCabalFile = "1l6v0yy0bb72k0gp58s8vykxyj8qncijax7ds42wgfn378ry8w4j";
+       revision = "12";
+       editedCabalFile = "0rpr0j150584h4l8mn3ziq4r055w0n24sxai20b3iqhkrd10vmk1";
        libraryHaskellDepends = [
          base containers data-default-class lens linear
        ];
@@ -111825,8 +111934,8 @@ self: {
      }:
      mkDerivation {
        pname = "futhark";
-       version = "0.25.12";
-       sha256 = "1py5adf6y2swy9f2kh2ydp76cqf3351vizfnrrv6hqcqsjdx8ys4";
+       version = "0.25.13";
+       sha256 = "03hx8lq30bwdgbg52lcb4xd8lclcc8yj49cnzcjxx9p21sji3gfl";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -112614,8 +112723,8 @@ self: {
      }:
      mkDerivation {
        pname = "gargoyle";
-       version = "0.1.1.1";
-       sha256 = "1c1pcv7vs7h9v7v1drjxilz7dw3b0fzpg9yl72h5ahjdfdc6xcqp";
+       version = "0.1.2.0";
+       sha256 = "1jj1pgzikg2zw5zmkjn9kh45as5fh0ifi3kragizbbly8qy60nwl";
        libraryHaskellDepends = [
          base directory filelock filepath network process unix
        ];
@@ -117366,8 +117475,8 @@ self: {
      }:
      mkDerivation {
        pname = "ghc-source-gen";
-       version = "0.4.4.0";
-       sha256 = "0rf7qbncsqmndxhsxngwwz2a5ijwsxmjhkdw3zz2awq51skdapwr";
+       version = "0.4.4.1";
+       sha256 = "0fbzvybj86apy4xkx1m4gbp7gybmd87ab64f6sngpsbkk5shxsrk";
        libraryHaskellDepends = [ base ghc ];
        testHaskellDepends = [
          base ghc ghc-paths QuickCheck tasty tasty-hunit tasty-quickcheck
@@ -117523,19 +117632,19 @@ self: {
 
   "ghc-tags" = callPackage
     ({ mkDerivation, aeson, async, attoparsec, base, bytestring
-     , containers, deepseq, directory, filepath, ghc, ghc-boot
-     , ghc-paths, optparse-applicative, process, stm, temporary, text
-     , time, vector, yaml
+     , containers, deepseq, directory, filepath, ghc-lib, ghc-paths
+     , optparse-applicative, process, stm, temporary, text, time, vector
+     , yaml
      }:
      mkDerivation {
        pname = "ghc-tags";
-       version = "1.7";
-       sha256 = "17189yi1zffgcdwx0nb6n4pbv3jhfajhfnag84fnqwy4kbvl5ma4";
+       version = "1.8";
+       sha256 = "0gljssyq1ahgl65vnqqa5s1vglzdisx8wp5p2hwh09diwa2ms9mw";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
          aeson async attoparsec base bytestring containers deepseq directory
-         filepath ghc ghc-boot ghc-paths optparse-applicative process stm
+         filepath ghc-lib ghc-paths optparse-applicative process stm
          temporary text time vector yaml
        ];
        description = "Utility for generating ctags and etags with GHC API";
@@ -122056,6 +122165,35 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "glob-imports" = callPackage
+    ({ mkDerivation, base, directory, discover-instances, dlist
+     , file-embed, filepath, hspec, hspec-discover, mtl, some-dict-of
+     , template-haskell, text
+     }:
+     mkDerivation {
+       pname = "glob-imports";
+       version = "0.0.1.0";
+       sha256 = "1a7n5mn7pd1m1hjw1cymw3lx6gf9yp4s068gsf72cm4zx4cvb6i8";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         base directory discover-instances dlist file-embed filepath mtl
+         some-dict-of template-haskell text
+       ];
+       executableHaskellDepends = [
+         base directory discover-instances dlist file-embed filepath mtl
+         some-dict-of template-haskell text
+       ];
+       testHaskellDepends = [
+         base directory discover-instances dlist file-embed filepath hspec
+         hspec-discover mtl some-dict-of template-haskell text
+       ];
+       testToolDepends = [ hspec-discover ];
+       description = "Import modules for metaprogramming";
+       license = lib.licenses.bsd3;
+       mainProgram = "glob-imports";
+     }) {};
+
   "glob-posix" = callPackage
     ({ mkDerivation, base, criterion, directory, filepath, Glob
      , MissingH, tasty, tasty-expected-failure, tasty-hunit, unix
@@ -122859,13 +122997,16 @@ self: {
      }) {};
 
   "gnutls" = callPackage
-    ({ mkDerivation, base, bytestring, gnutls, monads-tf, transformers
+    ({ mkDerivation, base, bytestring, gnutls, transformers
+     , unexceptionalio-trans
      }:
      mkDerivation {
        pname = "gnutls";
-       version = "0.2";
-       sha256 = "1c5pm0d80wpgh2bkcgbvmc72agf89h8ghfnrn1m1x3fljbgzvrn0";
-       libraryHaskellDepends = [ base bytestring monads-tf transformers ];
+       version = "0.3";
+       sha256 = "1v8haxpj2pfx3fjbjfp16r9488l9gj7ih26g978ampb5nwnq3gry";
+       libraryHaskellDepends = [
+         base bytestring transformers unexceptionalio-trans
+       ];
        librarySystemDepends = [ gnutls ];
        libraryPkgconfigDepends = [ gnutls ];
        description = "Bindings for GNU libgnutls";
@@ -126043,8 +126184,8 @@ self: {
      }:
      mkDerivation {
        pname = "gothic";
-       version = "0.1.8.1";
-       sha256 = "08d80gv55vfxyy88b0wdzwvxi8kzjv1pgfknffxsvnbk2bf0nmgf";
+       version = "0.1.8.2";
+       sha256 = "1mqkkla4ipibp7y7aiy466qrqcapra4n2xx8an07c1inwkpsxzw1";
        libraryHaskellDepends = [
          aeson base binary bytestring connection exceptions hashable
          http-client http-client-tls http-conduit http-types lens lens-aeson
@@ -128426,10 +128567,8 @@ self: {
      }:
      mkDerivation {
        pname = "gsasl";
-       version = "0.3.7";
-       sha256 = "11i12r9s30jrq8hkgqagf2fd129r6ya607s9ibw549ablsxgr507";
-       revision = "1";
-       editedCabalFile = "1c806a82qd1hkxxfh1mwk0i062bz6fkaap5ys3n4x9n6wjv7ilin";
+       version = "0.4.0";
+       sha256 = "1sjbnh2rk9nn4ygngnqsjgybn736vr2sz0ixlcavijwrv2mm1bfr";
        libraryHaskellDepends = [
          base bytestring monad-loops transformers
        ];
@@ -130511,7 +130650,6 @@ self: {
        doHaddock = false;
        description = "CLI tool for Hackage";
        license = lib.licenses.gpl3Plus;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hackage-cli";
      }) {};
 
@@ -133569,7 +133707,6 @@ self: {
        ];
        description = "Support for using Heist templates in Happstack";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "happstack-helpers" = callPackage
@@ -139450,6 +139587,35 @@ self: {
        license = lib.licenses.mit;
      }) {};
 
+  "hasql_1_6_4_1" = callPackage
+    ({ mkDerivation, aeson, attoparsec, base, bytestring
+     , bytestring-strict-builder, contravariant, contravariant-extras
+     , criterion, dlist, hashable, hashtables, mtl, network-ip
+     , postgresql-binary, postgresql-libpq, profunctors
+     , quickcheck-instances, rerebase, scientific, tasty, tasty-hunit
+     , tasty-quickcheck, text, text-builder, time, transformers, uuid
+     , vector
+     }:
+     mkDerivation {
+       pname = "hasql";
+       version = "1.6.4.1";
+       sha256 = "1qdgwwx6pm8r2mq30nagnap01aqdn5rr4p2jizbkz85nfrf46jxc";
+       libraryHaskellDepends = [
+         aeson attoparsec base bytestring bytestring-strict-builder
+         contravariant dlist hashable hashtables mtl network-ip
+         postgresql-binary postgresql-libpq profunctors scientific text
+         text-builder time transformers uuid vector
+       ];
+       testHaskellDepends = [
+         contravariant-extras quickcheck-instances rerebase tasty
+         tasty-hunit tasty-quickcheck
+       ];
+       benchmarkHaskellDepends = [ criterion rerebase ];
+       description = "An efficient PostgreSQL driver with a flexible mapping API";
+       license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "hasql-backend" = callPackage
     ({ mkDerivation, base, base-prelude, bytestring, either, free
      , list-t, text, transformers, vector
@@ -142490,8 +142656,8 @@ self: {
      }:
      mkDerivation {
        pname = "hedgehog-extras";
-       version = "0.6.0.0";
-       sha256 = "11cngwhjspp5cag1kxzii50b6rf67951jvq2ka0k8cgwsg0dxm5a";
+       version = "0.6.0.1";
+       sha256 = "181g8csf4gr61a3qypv0jw1k83dn9rydblc7qyr5ckkib0iwmnc3";
        libraryHaskellDepends = [
          aeson aeson-pretty async base bytestring deepseq Diff directory
          exceptions filepath hedgehog http-conduit lifted-async lifted-base
@@ -143020,8 +143186,6 @@ self: {
        ];
        description = "An Haskell template system supporting both HTML5 and XML";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "heist-aeson" = callPackage
@@ -143038,7 +143202,6 @@ self: {
        ];
        description = "Use JSON directly from Heist templates";
        license = lib.licenses.publicDomain;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "heist-async" = callPackage
@@ -143052,7 +143215,6 @@ self: {
        ];
        description = "Adding support for asynchronous updates (\"AJAX\") with heist";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "heist-emanote" = callPackage
@@ -143112,7 +143274,6 @@ self: {
        ];
        description = "Extra heist functionality";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "helf" = callPackage
@@ -143749,8 +143910,8 @@ self: {
      }:
      mkDerivation {
        pname = "hercules-ci-cli";
-       version = "0.3.6";
-       sha256 = "1wsgjj7asq6a0p8aja6mqcjy1qxpbwbii65fw9w6ilmmacpfh6yy";
+       version = "0.3.6.1";
+       sha256 = "1m16m0bi230j0k109zvq977vcsyrgxsyv6m5hnjyvkxqsvrl490q";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -152143,12 +152304,12 @@ self: {
      , hs-opentelemetry-sdk, hs-opentelemetry-utils-exceptions
      , hs-opentelemetry-vendor-honeycomb, http-types
      , optparse-applicative, posix-escape, text, time, typed-process
-     , unliftio
+     , unliftio, unordered-containers
      }:
      mkDerivation {
        pname = "hotel-california";
-       version = "0.0.3.0";
-       sha256 = "11r2bd9ralfv2vzd5ikw83bgz014hhs36g4bxfjxk5gqq65fkkh1";
+       version = "0.0.4.0";
+       sha256 = "169i39gmm6dlf7yq3jvx87fba2i179brhvnmpg7pqdnnclgjjklh";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -152156,21 +152317,21 @@ self: {
          hs-opentelemetry-propagator-w3c hs-opentelemetry-sdk
          hs-opentelemetry-utils-exceptions hs-opentelemetry-vendor-honeycomb
          http-types optparse-applicative posix-escape text time
-         typed-process unliftio
+         typed-process unliftio unordered-containers
        ];
        executableHaskellDepends = [
          base bytestring hs-opentelemetry-api hs-opentelemetry-exporter-otlp
          hs-opentelemetry-propagator-w3c hs-opentelemetry-sdk
          hs-opentelemetry-utils-exceptions hs-opentelemetry-vendor-honeycomb
          http-types optparse-applicative posix-escape text time
-         typed-process unliftio
+         typed-process unliftio unordered-containers
        ];
        testHaskellDepends = [
          base bytestring hs-opentelemetry-api hs-opentelemetry-exporter-otlp
          hs-opentelemetry-propagator-w3c hs-opentelemetry-sdk
          hs-opentelemetry-utils-exceptions hs-opentelemetry-vendor-honeycomb
          http-types optparse-applicative posix-escape text time
-         typed-process unliftio
+         typed-process unliftio unordered-containers
        ];
        license = lib.licenses.bsd3;
        mainProgram = "hotel";
@@ -154107,8 +154268,8 @@ self: {
     ({ mkDerivation, base, containers, emojis, text }:
      mkDerivation {
        pname = "hs-openmoji-data";
-       version = "14.0.0";
-       sha256 = "1slaaahm22mrc91g8j3c3m1ln5hjhin0cr8nspi53ykl7h4rb41h";
+       version = "15.0.0";
+       sha256 = "09svghs0bd01nl7aw19yykm6kcz014sn2mwhavhrzgb1ncf9mh4h";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [ base text ];
@@ -157044,6 +157205,23 @@ self: {
        license = lib.licenses.mit;
      }) {};
 
+  "hslua-module-doclayout_1_1_1" = callPackage
+    ({ mkDerivation, base, doclayout, hslua, tasty, tasty-hunit
+     , tasty-lua, text
+     }:
+     mkDerivation {
+       pname = "hslua-module-doclayout";
+       version = "1.1.1";
+       sha256 = "051rvq7x8cnby0fv14i9qy0j1d46rkmwbx5b09nqgb51i03wsivf";
+       libraryHaskellDepends = [ base doclayout hslua text ];
+       testHaskellDepends = [
+         base doclayout hslua tasty tasty-hunit tasty-lua text
+       ];
+       description = "Lua module wrapping Text.DocLayout.";
+       license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "hslua-module-path" = callPackage
     ({ mkDerivation, base, filepath, hslua-core, hslua-marshalling
      , hslua-packaging, tasty, tasty-hunit, tasty-lua, text
@@ -158379,7 +158557,6 @@ self: {
        ];
        description = "A library for testing with Hspec and the Snap Web Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hspec-stack-rerun" = callPackage
@@ -159559,24 +159736,24 @@ self: {
 
   "htalkat" = callPackage
     ({ mkDerivation, array, asn1-encoding, asn1-types, base, bytestring
-     , containers, cryptonite, data-default-class, data-hash, directory
-     , exceptions, filelock, filepath, hourglass, hscurses, memory, mtl
-     , ncurses, network, network-simple, pem, process, rset, safe
-     , temporary, text, time, tls, transformers, unix, x509
-     , x509-validation
+     , containers, crypton, crypton-x509, crypton-x509-validation
+     , data-default-class, data-hash, directory, exceptions, filelock
+     , filepath, hourglass, hscurses, memory, mtl, ncurses, network
+     , network-simple, pem, process, rset, safe, temporary, text, time
+     , tls, transformers, unix
      }:
      mkDerivation {
        pname = "htalkat";
-       version = "0.1.2.3";
-       sha256 = "1z2mdkacnchrjd2w1czgwjr0gnm63d9mm500br7r89gc0qjkbi26";
+       version = "0.1.2.4";
+       sha256 = "0ckqri1ilkjgr71774y7hsdp3w9if5yr99lldxsprmz5k30csrnx";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
-         array asn1-encoding asn1-types base bytestring containers
-         cryptonite data-default-class data-hash directory exceptions
-         filelock filepath hourglass hscurses memory mtl network
-         network-simple pem process rset safe temporary text time tls
-         transformers unix x509 x509-validation
+         array asn1-encoding asn1-types base bytestring containers crypton
+         crypton-x509 crypton-x509-validation data-default-class data-hash
+         directory exceptions filelock filepath hourglass hscurses memory
+         mtl network network-simple pem process rset safe temporary text
+         time tls transformers unix
        ];
        executablePkgconfigDepends = [ ncurses ];
        description = "Talk across TLS";
@@ -159798,6 +159975,20 @@ self: {
        license = lib.licenses.mit;
      }) {};
 
+  "html-entities_1_1_4_7" = callPackage
+    ({ mkDerivation, attoparsec, base, text, unordered-containers }:
+     mkDerivation {
+       pname = "html-entities";
+       version = "1.1.4.7";
+       sha256 = "0xyg4jal4whh21c6cbizw0phgydgw0873wz7pmh8b5lngpkfcs0m";
+       libraryHaskellDepends = [
+         attoparsec base text unordered-containers
+       ];
+       description = "A codec library for HTML-escaped text and HTML-entities";
+       license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "html-entity" = callPackage
     ({ mkDerivation, attoparsec, base, Cabal, cabal-doctest, doctest
      , text, unordered-containers
@@ -160928,13 +161119,13 @@ self: {
      , bytestring, case-insensitive, containers, cryptohash-sha1
      , directory, HsOpenSSL, hspec, hspec-expectations, HUnit
      , io-streams, lifted-base, mtl, network, network-uri
-     , openssl-streams, snap, snap-core, snap-server, system-fileio
-     , system-filepath, text, transformers, unordered-containers, xor
+     , openssl-streams, snap, snap-core, snap-server, system-filepath
+     , text, transformers, unordered-containers, xor
      }:
      mkDerivation {
        pname = "http-io-streams";
-       version = "0.1.6.3";
-       sha256 = "0m8g00gjwvbjjnvph93c54dm0s5g34zf1ycjd0v5m3ghgsi79q23";
+       version = "0.1.6.4";
+       sha256 = "134jzsgv53nagbpv3p6pyhi4mdmkmhvfmwh1v6j87rm7jkah1m6k";
        libraryHaskellDepends = [
          attoparsec base base64-bytestring binary blaze-builder
          brotli-streams bytestring case-insensitive containers
@@ -160946,12 +161137,11 @@ self: {
          base64-bytestring blaze-builder bytestring case-insensitive
          containers directory HsOpenSSL hspec hspec-expectations HUnit
          io-streams lifted-base mtl network network-uri openssl-streams snap
-         snap-core snap-server system-fileio system-filepath text
-         transformers unordered-containers
+         snap-core snap-server system-filepath text transformers
+         unordered-containers
        ];
        description = "HTTP and WebSocket client based on io-streams";
        license = "BSD-3-Clause AND GPL-2.0-or-later";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "http-kinder" = callPackage
@@ -183710,6 +183900,19 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "leancheck_1_0_2" = callPackage
+    ({ mkDerivation, base, template-haskell }:
+     mkDerivation {
+       pname = "leancheck";
+       version = "1.0.2";
+       sha256 = "0sp2rvz4h7mbra5jmn71ds3xz0934hhmsssbhsfgvkifgk8vcb0i";
+       libraryHaskellDepends = [ base template-haskell ];
+       testHaskellDepends = [ base ];
+       description = "Enumerative property-based testing";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "leancheck-enum-instances" = callPackage
     ({ mkDerivation, base, enum-types, leancheck }:
      mkDerivation {
@@ -192820,8 +193023,8 @@ self: {
      }:
      mkDerivation {
        pname = "lzlib";
-       version = "1.0.7.2";
-       sha256 = "00hjq15jc94bf3lgzh33w7ksf3daw2l7x1qljn11lbr48a8a2zmi";
+       version = "1.0.7.3";
+       sha256 = "0jnzn9ks4nl47bqp68pj4mmg9fxy07gry75ra483ag15yv8jc585";
        libraryHaskellDepends = [ base bytestring ];
        libraryToolDepends = [ c2hs ];
        testHaskellDepends = [
@@ -195939,8 +196142,8 @@ self: {
        pname = "matrix-client";
        version = "0.1.5.0";
        sha256 = "0hmca0knk1z3zg6v7rqfr0019n76pdsr8xj9ndywjk4c733lxm18";
-       revision = "2";
-       editedCabalFile = "0zqjlpybdfvjdghbcp9557i6hakicxklhpwvc6l1gmr7vcc0l7sb";
+       revision = "3";
+       editedCabalFile = "0faw4nhpvfjz19789ng4nga1dgx2ycg4zskyizkmbzyvjkambf67";
        libraryHaskellDepends = [
          aeson aeson-casing base base64 bytestring containers exceptions
          hashable http-client http-client-tls http-types network-uri
@@ -198838,6 +199041,23 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "microlens-platform_0_4_3_5" = callPackage
+    ({ mkDerivation, base, hashable, microlens, microlens-ghc
+     , microlens-mtl, microlens-th, text, unordered-containers, vector
+     }:
+     mkDerivation {
+       pname = "microlens-platform";
+       version = "0.4.3.5";
+       sha256 = "0ch7ln612j7inw6jrjxjccsyjd9fz4zwwjcw97313r4yfflhwff4";
+       libraryHaskellDepends = [
+         base hashable microlens microlens-ghc microlens-mtl microlens-th
+         text unordered-containers vector
+       ];
+       description = "microlens + all batteries included (best for apps)";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "microlens-process" = callPackage
     ({ mkDerivation, base, Cabal, cabal-doctest, doctest, filepath
      , microlens, process
@@ -208716,7 +208936,6 @@ self: {
        ];
        description = "Sessions and continuations for Snap web apps";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "mysnapsession-example" = callPackage
@@ -208736,7 +208955,6 @@ self: {
        ];
        description = "Example projects using mysnapsession";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "mysql" = callPackage
@@ -209690,6 +209908,18 @@ self: {
        license = lib.licenses.mit;
      }) {};
 
+  "nanotime" = callPackage
+    ({ mkDerivation, base, tasty, tasty-hunit, time }:
+     mkDerivation {
+       pname = "nanotime";
+       version = "0.2.0";
+       sha256 = "179g3psf60ay53c1l7n4q5n7a633dv8wdpnvf73a6sj7qf6bv2zn";
+       libraryHaskellDepends = [ base time ];
+       testHaskellDepends = [ base tasty tasty-hunit time ];
+       description = "a tiny time library";
+       license = lib.licenses.bsd3;
+     }) {};
+
   "nanovg" = callPackage
     ({ mkDerivation, base, bytestring, c2hs, containers, freetype, glew
      , hspec, inline-c, libGL, libGLU, libX11, QuickCheck, text, vector
@@ -212015,15 +212245,15 @@ self: {
 
   "network-protocol-xmpp" = callPackage
     ({ mkDerivation, base, bytestring, gnuidn, gnutls, gsasl
-     , libxml-sax, monads-tf, network, network-simple, text
-     , transformers, xml-types
+     , libxml-sax, network, network-simple, text, transformers
+     , xml-types
      }:
      mkDerivation {
        pname = "network-protocol-xmpp";
-       version = "0.4.10";
-       sha256 = "03xlw8337lzwp7f5jvbvgirf546pfmfsfjvnik08qjjy1rfn5jji";
+       version = "0.5.1";
+       sha256 = "1fd8rq235lbpkdlashsqk01ymxbbh6q1hng706h5lw0v49wpvd7i";
        libraryHaskellDepends = [
-         base bytestring gnuidn gnutls gsasl libxml-sax monads-tf network
+         base bytestring gnuidn gnutls gsasl libxml-sax network
          network-simple text transformers xml-types
        ];
        description = "Client library for the XMPP protocol";
@@ -213678,21 +213908,20 @@ self: {
      , cli-git, cli-nix, containers, cryptonite, data-default, directory
      , either, exceptions, extra, filepath, github, here, lens
      , logging-effect, megaparsec, memory, modern-uri, monad-logger, mtl
-     , optparse-applicative, process, template-haskell, temporary, text
-     , time, unix, which, yaml
+     , optparse-applicative, temporary, text, time, unix, which, yaml
      }:
      mkDerivation {
        pname = "nix-thunk";
-       version = "0.5.0.0";
-       sha256 = "06pn43ckxh0792if41q7prdg8705gcvplrf1f02i5ix3hddwq2l1";
+       version = "0.7.0.0";
+       sha256 = "03qh3691242n0yza6mk66d2l3gmhipfh1pk04qb4fzm9mhb472ps";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
          aeson aeson-pretty base bytestring cli-extras cli-git cli-nix
          containers cryptonite data-default directory either exceptions
          extra filepath github here lens logging-effect megaparsec memory
-         modern-uri monad-logger mtl optparse-applicative process
-         template-haskell temporary text time unix which yaml
+         modern-uri monad-logger mtl optparse-applicative temporary text
+         time unix which yaml
        ];
        executableHaskellDepends = [
          base cli-extras optparse-applicative text
@@ -217692,8 +217921,8 @@ self: {
      }:
      mkDerivation {
        pname = "om-http";
-       version = "0.3.0.6";
-       sha256 = "0qxv6xp0bhd2jdmc0zbbbd031ic5l72fgpl0gbvar3469paya397";
+       version = "0.3.0.7";
+       sha256 = "0lmca3l4pbhkrxfqwhvw4x6ds6bxml70agi73f5q509iwi3997ni";
        libraryHaskellDepends = [
          async base bytestring directory filepath http-types mime-types
          monad-logger network om-show safe-exceptions servant
@@ -217798,8 +218027,10 @@ self: {
     ({ mkDerivation, base, containers, ghc, safe }:
      mkDerivation {
        pname = "om-plugin-imports";
-       version = "0.1.0.5";
-       sha256 = "1dz9iwiyn6x2w1f6y3y2f7l30ajg6nr2s65dphrlrd7cnf4fvpdz";
+       version = "0.2.0.0";
+       sha256 = "0slklr71ydis12mdjrs8p8s2aff2xgr6xjf78ddw4zj5fisg4s92";
+       revision = "1";
+       editedCabalFile = "0rvllrq6bm08kpn641b4fh33y3ybbhpii96z5y23jykzw1xjlsbv";
        libraryHaskellDepends = [ base containers ghc safe ];
        description = "Plugin-based import warnings";
        license = lib.licenses.mit;
@@ -225996,7 +226227,6 @@ self: {
        ];
        description = "Library for representing and manipulating type-safe file paths";
        license = lib.licenses.bsd3;
-       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "pathtype" = callPackage
@@ -229593,12 +229823,12 @@ self: {
      }) {};
 
   "phonetic-languages-constraints-array" = callPackage
-    ({ mkDerivation, base, subG }:
+    ({ mkDerivation, base, monoid-insertleft }:
      mkDerivation {
        pname = "phonetic-languages-constraints-array";
-       version = "0.7.3.0";
-       sha256 = "1iykr6d1gfrvkfxfd5dipmd45y5frg8j3lp8xxlvwhsakzxp6vsy";
-       libraryHaskellDepends = [ base subG ];
+       version = "0.8.0.0";
+       sha256 = "08jni7b0llvx5gwcn7wl99a1xi449wjid46m3iq7hbwvbkaghhcw";
+       libraryHaskellDepends = [ base monoid-insertleft ];
        description = "Constraints to filter the needed permutations";
        license = lib.licenses.mit;
      }) {};
@@ -229678,12 +229908,12 @@ self: {
      }) {};
 
   "phonetic-languages-permutations-array" = callPackage
-    ({ mkDerivation, base, subG }:
+    ({ mkDerivation, base, monoid-insertleft }:
      mkDerivation {
        pname = "phonetic-languages-permutations-array";
-       version = "0.4.0.0";
-       sha256 = "0z6zwzfngfhwy8lqylv06xd6lqdxrsrflhjpvqqv3hj68am5p17j";
-       libraryHaskellDepends = [ base subG ];
+       version = "0.5.0.0";
+       sha256 = "1ricwaw0da2fi4l5p7iwspcr6j6ldzjkb8zfi3dsicrgfkakpbkz";
+       libraryHaskellDepends = [ base monoid-insertleft ];
        description = "Permutations and universal set related functions for the phonetic-languages series";
        license = lib.licenses.mit;
      }) {};
@@ -229760,16 +229990,16 @@ self: {
      }) {};
 
   "phonetic-languages-simplified-base" = callPackage
-    ({ mkDerivation, base, phonetic-languages-basis
-     , phonetic-languages-permutations-array, subG
+    ({ mkDerivation, base, minmax, monoid-insertleft
+     , phonetic-languages-basis, phonetic-languages-permutations-array
      }:
      mkDerivation {
        pname = "phonetic-languages-simplified-base";
-       version = "0.7.1.0";
-       sha256 = "1rjmkrlcfgv3n14y5rmg0sxnq409m3jxrjxvz8hznqprjalwkc79";
+       version = "0.8.0.0";
+       sha256 = "1adi6vs3p0q7d3032favk7fymjljx6wmxwz8jxjghm1kj6az0clk";
        libraryHaskellDepends = [
-         base phonetic-languages-basis phonetic-languages-permutations-array
-         subG
+         base minmax monoid-insertleft phonetic-languages-basis
+         phonetic-languages-permutations-array
        ];
        description = "A basics of the phonetic-languages functionality that can be groupped";
        license = lib.licenses.mit;
@@ -239371,6 +239601,8 @@ self: {
        pname = "primitive-unlifted";
        version = "2.1.0.0";
        sha256 = "07ix39sraijgajprpzdbnl67m8ghixxbqg93k4m02k1gi83j2d31";
+       revision = "1";
+       editedCabalFile = "169j22x9xbw35pgsqixqbjhk5gbshbf1cvq2i84yz4b3g74164gg";
        libraryHaskellDepends = [
          array base bytestring primitive text-short
        ];
@@ -241429,8 +241661,8 @@ self: {
      }:
      mkDerivation {
        pname = "proto-lens-protobuf-types";
-       version = "0.7.1.3";
-       sha256 = "1jlirab314ca95yb15wgnxzyra7jfchw8xdgymsbcisfp1qqvjbb";
+       version = "0.7.2.0";
+       sha256 = "0500rwh5rmxyd49ah6nca5d7m9vbib9vmggyi1ybd0n36fcm7wzy";
        setupHaskellDepends = [ base Cabal proto-lens-setup ];
        libraryHaskellDepends = [
          base lens-family proto-lens proto-lens-runtime text
@@ -248709,8 +248941,8 @@ self: {
        pname = "readable";
        version = "0.3.1";
        sha256 = "1ja39cg26wy2fs00gi12x7iq5k8i366pbqi3p916skfa5jnkfc3h";
-       revision = "1";
-       editedCabalFile = "0dywlvxjszqa1dj5r1cva0viv2l1hm8mw75zddnf96pfpd00fmga";
+       revision = "2";
+       editedCabalFile = "1190pzpd10r8d59h7ks1yahnpj8h8hal2i7y6mx488bwc9iixdqk";
        libraryHaskellDepends = [ base bytestring text ];
        description = "Reading from Text and ByteString";
        license = lib.licenses.bsd3;
@@ -250382,6 +250614,7 @@ self: {
        ];
        description = "Use colonnade with reflex-dom";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "reflex-dom-contrib" = callPackage
@@ -250829,6 +251062,7 @@ self: {
        description = "Helper widgets for reflex-localize";
        license = lib.licenses.mit;
        badPlatforms = [ "aarch64-linux" ] ++ lib.platforms.darwin;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "reflex-monad-auth" = callPackage
@@ -250978,18 +251212,19 @@ self: {
     ({ mkDerivation, base, bimap, containers, data-default
      , dependent-map, dependent-sum, exception-transformers, exceptions
      , extra, hspec, mmorph, mtl, ordered-containers, primitive, ref-tf
-     , reflex, stm, text, time, transformers, vty
+     , reflex, stm, text, time, transformers, vty, vty-crossplatform
      }:
      mkDerivation {
        pname = "reflex-vty";
-       version = "0.5.1.0";
-       sha256 = "0icq92xgk720k4q3qm6ib1p8xj1kqcxd64j3zsva23np9pql4sh1";
+       version = "0.5.2.0";
+       sha256 = "0aszgik0iir6f0n9zzak7w8s7cpc6sh77f5nbkgdyqswscnsfacq";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
          base bimap containers data-default dependent-map dependent-sum
          exception-transformers exceptions mmorph mtl ordered-containers
          primitive ref-tf reflex stm text time transformers vty
+         vty-crossplatform
        ];
        executableHaskellDepends = [
          base containers reflex text time transformers vty
@@ -254216,6 +254451,23 @@ self: {
        broken = true;
      }) {};
 
+  "resp" = callPackage
+    ({ mkDerivation, base, bytestring, QuickCheck, scanner, tasty
+     , tasty-hunit, tasty-quickcheck, utf8-string
+     }:
+     mkDerivation {
+       pname = "resp";
+       version = "2.0.0";
+       sha256 = "029vark4k69lvcsn2p9m0yniack09csjxn2j7p0vwqkszbyz209z";
+       libraryHaskellDepends = [ base bytestring scanner ];
+       testHaskellDepends = [
+         base bytestring QuickCheck scanner tasty tasty-hunit
+         tasty-quickcheck utf8-string
+       ];
+       description = "A fast, non-backtracking parser for the redis RESP3 protocol";
+       license = lib.licenses.bsd3;
+     }) {};
+
   "respond" = callPackage
     ({ mkDerivation, aeson, base, bifunctors, bytestring, containers
      , data-default-class, exceptions, fast-logger, formatting, HList
@@ -256131,6 +256383,29 @@ self: {
        broken = true;
      }) {};
 
+  "risk-weaver" = callPackage
+    ({ mkDerivation, aeson, base, bytestring, containers, file-embed
+     , filepath, inline-c, JuicyPixels, optparse-applicative, random
+     , safe-exceptions, sixel, text, transformers, vector
+     }:
+     mkDerivation {
+       pname = "risk-weaver";
+       version = "0.1.0.1";
+       sha256 = "0hbr37lxawg5d5azgpdih2rqhl1jyfz803ds1vhg12d5vxwgfdz1";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         aeson base bytestring containers file-embed filepath inline-c
+         JuicyPixels optparse-applicative random safe-exceptions sixel text
+         transformers vector
+       ];
+       executableHaskellDepends = [ base ];
+       testHaskellDepends = [ base ];
+       description = "A DSL for Risk-oriented Object Detection Requirements";
+       license = lib.licenses.mit;
+       mainProgram = "risk-weaver-exe";
+     }) {};
+
   "rison" = callPackage
     ({ mkDerivation, aeson, attoparsec, base, bytestring, hspec
      , scientific, text, unordered-containers, vector
@@ -266913,8 +267188,8 @@ self: {
      }:
      mkDerivation {
        pname = "servant-serf";
-       version = "0.3.1.4";
-       sha256 = "0vl8bs8r0z8rb1v3pd79sbb00b9f7a7i1q85csr313wc9nss6y7p";
+       version = "0.3.1.6";
+       sha256 = "1pqr2cp85k83gy384qjl27kqznpngr85gv6sk593f13nhfxygwh9";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -267072,7 +267347,6 @@ self: {
        ];
        description = "A family of combinators for defining webservices APIs and serving them";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "snap-greet";
      }) {};
 
@@ -267957,7 +268231,6 @@ self: {
        ];
        description = "Snap bindings for serversession";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "serversession-frontend-wai" = callPackage
@@ -268080,7 +268353,6 @@ self: {
        ];
        description = "Snaplet for the ses-html package";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sessions" = callPackage
@@ -271904,15 +272176,23 @@ self: {
      }) {};
 
   "simple-sql-parser" = callPackage
-    ({ mkDerivation, base, mtl, parsec, pretty, tasty, tasty-hunit }:
+    ({ mkDerivation, base, containers, megaparsec, mtl
+     , parser-combinators, prettyprinter, tasty, tasty-hunit, text
+     }:
      mkDerivation {
        pname = "simple-sql-parser";
-       version = "0.6.0";
-       sha256 = "11jpqh00nfdldpanrcy01jd6xyg4xvz3b8g4csc8kswc47wff82i";
+       version = "0.7.0";
+       sha256 = "1k1rmpwry3jmwnbydmb3wj1wpv7kc83q25hd4jipsw3w3id514k1";
        isLibrary = true;
        isExecutable = true;
-       libraryHaskellDepends = [ base mtl parsec pretty ];
-       testHaskellDepends = [ base mtl parsec pretty tasty tasty-hunit ];
+       libraryHaskellDepends = [
+         base containers megaparsec mtl parser-combinators prettyprinter
+         text
+       ];
+       testHaskellDepends = [
+         base containers megaparsec mtl parser-combinators prettyprinter
+         tasty tasty-hunit text
+       ];
        description = "A parser for SQL";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
@@ -275096,7 +275376,6 @@ self: {
        ];
        description = "Top-level package for the Snap Web Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
@@ -275146,7 +275425,6 @@ self: {
        ];
        description = "Command-line tool to manage Snap AuthManager database";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "snap-auth-cli";
      }) {};
 
@@ -275268,7 +275546,6 @@ self: {
        ];
        description = "Collect errors in batches and dispatch them";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snap-extras" = callPackage
@@ -275391,7 +275668,6 @@ self: {
        ];
        description = "Typesafe URLs for Snap applications";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snap-server" = callPackage
@@ -275497,7 +275773,6 @@ self: {
        ];
        description = "A library for BDD-style testing with the Snap Web Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snap-utils" = callPackage
@@ -275515,7 +275790,6 @@ self: {
        ];
        description = "Snap Framework utilities";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snap-web-routes" = callPackage
@@ -275531,7 +275805,6 @@ self: {
        ];
        description = "Type safe URLs for Snap";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-acid-state" = callPackage
@@ -275545,7 +275818,6 @@ self: {
        ];
        description = "acid-state snaplet for Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-actionlog" = callPackage
@@ -275588,7 +275860,6 @@ self: {
        ];
        description = "Snap framework snaplet for the AMQP library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-auth-acid" = callPackage
@@ -275609,7 +275880,6 @@ self: {
        ];
        description = "Provides an Acid-State backend for the Auth Snaplet";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-coffee" = callPackage
@@ -275629,7 +275899,6 @@ self: {
        ];
        description = "CoffeeScript for Snap, auto-compilation and pre-compilation";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-css-min" = callPackage
@@ -275646,7 +275915,6 @@ self: {
        ];
        description = "A Snaplet for CSS minification";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-customauth" = callPackage
@@ -275686,7 +275954,6 @@ self: {
        ];
        description = "DEPRECATED! You should use standard Snap >= 0.9 \"environments\" functionality. It provided ability to easly read configuration based on given app environment given at command line, envs are defined in app configuration file";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-fay" = callPackage
@@ -275723,7 +275990,6 @@ self: {
        ];
        description = "Serve javascript files compiled with GHCJS";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-hasql" = callPackage
@@ -275795,7 +276061,6 @@ self: {
        ];
        description = "Snap framework snaplet for the Logger API library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-i18n" = callPackage
@@ -275819,7 +276084,6 @@ self: {
        ];
        description = "snaplet-i18n";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "demo";
      }) {};
 
@@ -275839,7 +276103,6 @@ self: {
        ];
        description = "Snap framework snaplet for the InfluxDB library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-lss" = callPackage
@@ -275873,7 +276136,6 @@ self: {
        ];
        description = "Snap framework snaplet for the Mandrill API library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-mongoDB" = callPackage
@@ -275908,7 +276170,6 @@ self: {
        ];
        description = "Minimalistic MongoDB Snaplet";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-mysql-simple" = callPackage
@@ -275929,7 +276190,6 @@ self: {
        ];
        description = "mysql-simple snaplet for the Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-oauth" = callPackage
@@ -275977,7 +276237,6 @@ self: {
        ];
        description = "persistent snaplet for the Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-postgresql-simple" = callPackage
@@ -276002,7 +276261,6 @@ self: {
        ];
        description = "postgresql-simple snaplet for the Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-postmark" = callPackage
@@ -276036,7 +276294,6 @@ self: {
        ];
        description = "Automatic (re)compilation of purescript projects";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-recaptcha" = callPackage
@@ -276054,7 +276311,6 @@ self: {
        ];
        description = "A ReCAPTCHA verification snaplet with Heist integration and connection sharing";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-redis" = callPackage
@@ -276074,7 +276330,6 @@ self: {
        ];
        description = "Redis support for Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-redson" = callPackage
@@ -276148,7 +276403,6 @@ self: {
        ];
        description = "Sass integration for Snap with request- and pre-compilation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-scoped-session" = callPackage
@@ -276165,7 +276419,6 @@ self: {
        ];
        description = "Modularised session state for Snaplets, in a Snaplet";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-sedna" = callPackage
@@ -276199,7 +276452,6 @@ self: {
        ];
        description = "Snaplet for the ses-html package";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-sqlite-simple" = callPackage
@@ -276230,7 +276482,6 @@ self: {
        ];
        description = "sqlite-simple snaplet for the Snap Framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-sqlite-simple-jwt-auth" = callPackage
@@ -276250,7 +276501,6 @@ self: {
        ];
        description = "Snaplet for JWT authentication with snaplet-sqlite-simple";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-stripe" = callPackage
@@ -276304,7 +276554,6 @@ self: {
        ];
        description = "Typed session snaplets and continuation-based programming for the Snap web framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-wordpress" = callPackage
@@ -276331,7 +276580,6 @@ self: {
        ];
        description = "A snaplet that communicates with wordpress over its api";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snappy" = callPackage
@@ -278438,6 +278686,29 @@ self: {
        hydraPlatforms = lib.platforms.none;
      }) {};
 
+  "specup" = callPackage
+    ({ mkDerivation, base, bytestring, extra, hspec, hspec-core
+     , megaparsec, optparse-applicative, stache, text, yaml
+     }:
+     mkDerivation {
+       pname = "specup";
+       version = "0.1.0.0";
+       sha256 = "12459f9i9yrp3skchzzbmj3y6cl8djr74l9r4dz4q0xr6rn27lsp";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         base bytestring extra megaparsec stache text yaml
+       ];
+       executableHaskellDepends = [
+         base bytestring optparse-applicative text
+       ];
+       testHaskellDepends = [ base bytestring hspec hspec-core text ];
+       description = "Manage the application of templates to custom yaml";
+       license = lib.licenses.gpl2Only;
+       mainProgram = "specup";
+       maintainers = [ lib.maintainers.danielrolls ];
+     }) {};
+
   "speechmatics" = callPackage
     ({ mkDerivation, aeson, base, bytestring, heavy-logger, HsOpenSSL
      , hspec, http-client, http-client-openssl, http-types
@@ -279550,6 +279821,28 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "sqlite-simple_0_4_19_0" = callPackage
+    ({ mkDerivation, attoparsec, base, base16-bytestring, blaze-builder
+     , blaze-textual, bytestring, containers, direct-sqlite, exceptions
+     , HUnit, Only, template-haskell, text, time, transformers
+     }:
+     mkDerivation {
+       pname = "sqlite-simple";
+       version = "0.4.19.0";
+       sha256 = "0fijx4shdr81wxw70m4wj7lqzn38iajlp48mbjva42890qb7swiq";
+       libraryHaskellDepends = [
+         attoparsec base blaze-builder blaze-textual bytestring containers
+         direct-sqlite exceptions Only template-haskell text time
+         transformers
+       ];
+       testHaskellDepends = [
+         base base16-bytestring bytestring direct-sqlite HUnit text time
+       ];
+       description = "Mid-Level SQLite client library";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "sqlite-simple-errors" = callPackage
     ({ mkDerivation, base, mtl, parsec, sqlite-simple, text }:
      mkDerivation {
@@ -281282,8 +281575,8 @@ self: {
      }:
      mkDerivation {
        pname = "stamina";
-       version = "0.1.0.2";
-       sha256 = "0j3sgpra7dxdjy93gcjjsfhm08670h4h9pbxlgrbrp840ic54mam";
+       version = "0.1.0.3";
+       sha256 = "0w130kf4vdbsjb4h0ycb1ykj5a3giallggnw0dpn88kzz88q7qjm";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -284892,6 +285185,35 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "string-interpolate_0_3_3_0" = callPackage
+    ({ mkDerivation, base, bytestring, criterion, deepseq, formatting
+     , haskell-src-exts, haskell-src-meta, hspec, hspec-core
+     , interpolate, neat-interpolation, QuickCheck, quickcheck-instances
+     , quickcheck-text, quickcheck-unicode, split, template-haskell
+     , text, text-conversions, unordered-containers, utf8-string
+     }:
+     mkDerivation {
+       pname = "string-interpolate";
+       version = "0.3.3.0";
+       sha256 = "1m4m9ivi29q90fvrinigqwz4qmnxnbi895l1gmsrp7j0bmwjxhrb";
+       libraryHaskellDepends = [
+         base bytestring haskell-src-exts haskell-src-meta split
+         template-haskell text text-conversions utf8-string
+       ];
+       testHaskellDepends = [
+         base bytestring hspec hspec-core QuickCheck quickcheck-instances
+         quickcheck-text quickcheck-unicode template-haskell text
+         unordered-containers
+       ];
+       benchmarkHaskellDepends = [
+         base bytestring criterion deepseq formatting interpolate
+         neat-interpolation QuickCheck text
+       ];
+       description = "Haskell string/text/bytestring interpolation that just works";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "string-interpreter" = callPackage
     ({ mkDerivation, base, cli-arguments, phonetic-languages-basis
      , phonetic-languages-permutations-array
@@ -287560,6 +287882,39 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "swagger2_2_8_8" = callPackage
+    ({ mkDerivation, aeson, aeson-pretty, base, base-compat-batteries
+     , bytestring, Cabal, cabal-doctest, containers, cookie, doctest
+     , generics-sop, Glob, hashable, hspec, hspec-discover, http-media
+     , HUnit, insert-ordered-containers, lens, mtl, network, optics-core
+     , optics-th, QuickCheck, quickcheck-instances, scientific
+     , template-haskell, text, time, transformers, unordered-containers
+     , utf8-string, uuid-types, vector
+     }:
+     mkDerivation {
+       pname = "swagger2";
+       version = "2.8.8";
+       sha256 = "1wvrxgkrgd6f9x2bfnxky9dc1vsnrib9xmvkrgxyqxkjm6gdmgzg";
+       setupHaskellDepends = [ base Cabal cabal-doctest ];
+       libraryHaskellDepends = [
+         aeson aeson-pretty base base-compat-batteries bytestring containers
+         cookie generics-sop hashable http-media insert-ordered-containers
+         lens mtl network optics-core optics-th QuickCheck scientific
+         template-haskell text time transformers unordered-containers
+         uuid-types vector
+       ];
+       testHaskellDepends = [
+         aeson base base-compat-batteries bytestring containers doctest Glob
+         hashable hspec HUnit insert-ordered-containers lens mtl QuickCheck
+         quickcheck-instances template-haskell text time
+         unordered-containers utf8-string vector
+       ];
+       testToolDepends = [ hspec-discover ];
+       description = "Swagger 2.0 data model";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "swapper" = callPackage
     ({ mkDerivation, base, binary, bytestring, deepseq, happstack-data
      , happstack-state, parallel, tokyocabinet
@@ -292118,6 +292473,22 @@ self: {
        license = lib.licenses.mit;
      }) {};
 
+  "tasty-inspection-testing_0_2_1" = callPackage
+    ({ mkDerivation, base, ghc, inspection-testing, tasty
+     , template-haskell
+     }:
+     mkDerivation {
+       pname = "tasty-inspection-testing";
+       version = "0.2.1";
+       sha256 = "0wl2xlnbmqdkwhi4ic6a4q4lxf9qg433lidi8d0hlp3ykrjpbcay";
+       libraryHaskellDepends = [
+         base ghc inspection-testing tasty template-haskell
+       ];
+       description = "Inspection testing support for tasty";
+       license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "tasty-integrate" = callPackage
     ({ mkDerivation, aeson, base, bytestring, cmdargs, containers
      , deepseq, directory, either, haskell-src-exts
@@ -295416,6 +295787,8 @@ self: {
        pname = "texrunner";
        version = "0.0.1.3";
        sha256 = "0lck7b6gw217jabgz2sa3r32i7yxm35hx32jn0s86dbckc2xqili";
+       revision = "1";
+       editedCabalFile = "1z719yygpzr8lsdvyldq1dca7lffll4wlbv7mkm7phyks6zfdn1m";
        libraryHaskellDepends = [
          attoparsec base bytestring directory filepath io-streams mtl
          process semigroups temporary
@@ -302828,6 +303201,7 @@ self: {
        ];
        description = "Reactive Type Safe Routing";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-server" = callPackage
@@ -309745,6 +310119,8 @@ self: {
        pname = "unix-bytestring";
        version = "0.4.0";
        sha256 = "0vpg1yfv69ks7b8vyci5l480nj3b90dfvkxdfhw4n3mgch4s6rh4";
+       revision = "1";
+       editedCabalFile = "0p9akxwacfkbhpiqp0nvdsk5lsxlr5l3b0dgz86fwf7pp2zsd82m";
        libraryHaskellDepends = [ base bytestring ];
        description = "Unix/Posix-specific functions for ByteStrings";
        license = lib.licenses.bsd3;
@@ -314435,6 +314811,26 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
+  "versions_6_0_5" = callPackage
+    ({ mkDerivation, base, deepseq, hashable, megaparsec, microlens
+     , parser-combinators, tasty, tasty-hunit, template-haskell, text
+     }:
+     mkDerivation {
+       pname = "versions";
+       version = "6.0.5";
+       sha256 = "0cigjr3jmh3gn02daxan54g57rrq8xirackcz7ri3ziv3fy4ffa1";
+       libraryHaskellDepends = [
+         base deepseq hashable megaparsec parser-combinators
+         template-haskell text
+       ];
+       testHaskellDepends = [
+         base megaparsec microlens tasty tasty-hunit template-haskell text
+       ];
+       description = "Types and parsers for software version numbers";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "vertexenum" = callPackage
     ({ mkDerivation, base, containers, hmatrix-glpk, tasty, tasty-hunit
      , vector-space
@@ -318675,7 +319071,6 @@ self: {
        ];
        description = "Wrappers for web frameworks to ease usage with the FP Complete environment";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-inv-route" = callPackage
@@ -324313,8 +324708,8 @@ self: {
      }:
      mkDerivation {
        pname = "xml-conduit-writer";
-       version = "0.1.1.4";
-       sha256 = "1fn5g9gya9402cyabzgfjbm2dbhli86hcwwk6a2g5mm6f0sbz792";
+       version = "0.1.1.5";
+       sha256 = "1ma25a6kknrhm8n3ldj5bq203dmg52nshhmvi7zf3lz56psjf1f1";
        libraryHaskellDepends = [
          base containers data-default dlist mtl text xml-conduit xml-types
        ];
