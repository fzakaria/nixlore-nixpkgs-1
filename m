From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskellPackages: move markBroken to broken.yaml
Date: Thu, 13 Feb 2025 21:35:28 +0000
Message-ID: <381864.patch.b3bdab23d92a@nixpkgs.nixlore.dev>
In-Reply-To: <381864@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864/commits/b3bdab23d92ab653be72fcf7ac499118938a3c7e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 25 -----------------
 .../configuration-hackage2nix/broken.yaml     | 15 +++++++++-
 .../transitive-broken.yaml                    |  2 ++
 .../haskell-modules/hackage-packages.nix      | 28 +++++++++++++++++++
 4 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c1a8ce26c4b5..c0bdcfed3dfa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -951,18 +951,6 @@ self: super: {
   # vector dependency < 0.12
   imagemagick = doJailbreak super.imagemagick;
 
-  # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
-  Elm = markBroken super.Elm;
-  elm-build-lib = markBroken super.elm-build-lib;
-  elm-compiler = markBroken super.elm-compiler;
-  elm-get = markBroken super.elm-get;
-  elm-make = markBroken super.elm-make;
-  elm-package = markBroken super.elm-package;
-  elm-reactor = markBroken super.elm-reactor;
-  elm-repl = markBroken super.elm-repl;
-  elm-server = markBroken super.elm-server;
-  elm-yesod = markBroken super.elm-yesod;
-
   # https://github.com/Euterpea/Euterpea2/issues/40
   Euterpea = doJailbreak super.Euterpea;
 
@@ -1057,9 +1045,6 @@ self: super: {
     };
   } super.djinn;
 
-  # We cannot build this package w/o the C library from <http://www.phash.org/>.
-  phash = markBroken super.phash;
-
   # https://github.com/Philonous/hs-stun/pull/1
   # Remove if a version > 0.1.0.1 ever gets released.
   stunclient = overrideCabal (drv: {
@@ -1109,9 +1094,6 @@ self: super: {
   # note: the library is unmaintained, no upstream issue
   dataenc = doJailbreak super.dataenc;
 
-  # horribly outdated (X11 interface changed a lot)
-  sindre = markBroken super.sindre;
-
   # Test suite occasionally runs for 1+ days on Hydra.
   distributed-process-tests = dontCheck super.distributed-process-tests;
 
@@ -1193,10 +1175,6 @@ self: super: {
     testToolDepends = drv.testToolDepends or [] ++ [ pkgs.git ];
   }) super.sensei;
 
-  # Depends on broken fluid.
-  fluid-idl-http-client = markBroken super.fluid-idl-http-client;
-  fluid-idl-scotty = markBroken super.fluid-idl-scotty;
-
   # Work around https://github.com/haskell/c2hs/issues/192.
   c2hs = dontCheck super.c2hs;
 
@@ -1411,9 +1389,6 @@ self: super: {
   # Test suite won't link for no apparent reason.
   constraints-deriving = dontCheck super.constraints-deriving;
 
-  # https://github.com/elliottt/hsopenid/issues/15
-  openid = markBroken super.openid;
-
   # https://github.com/erikd/hjsmin/issues/32
   hjsmin = dontCheck super.hjsmin;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 5d17a6ed4063..30c39e00b09a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1517,9 +1517,19 @@ broken-packages:
   - ekg-statsd # failure in job https://hydra.nixos.org/build/233200955 at 2023-09-02
   - elevator # failure in job https://hydra.nixos.org/build/233213794 at 2023-09-02
   - elision # failure in job https://hydra.nixos.org/build/233218969 at 2023-09-02
+  - Elm # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-build-lib # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-compiler # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
   - elm-export-persistent # failure in job https://hydra.nixos.org/build/233248910 at 2023-09-02
-  - elminator # failure in job https://hydra.nixos.org/build/252729949 at 2024-03-16
+  - elm-get # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-make # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-package # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-reactor # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-repl # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elm-server # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
   - elm-websocket # failure in job https://hydra.nixos.org/build/233192201 at 2023-09-02
+  - elm-yesod # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
+  - elminator # failure in job https://hydra.nixos.org/build/252729949 at 2024-03-16
   - elocrypt # failure in job https://hydra.nixos.org/build/233229627 at 2023-09-02
   - ema-generics # failure in job https://hydra.nixos.org/build/233200038 at 2023-09-02
   - emailaddress # failure in job https://hydra.nixos.org/build/233202700 at 2023-09-02
@@ -4275,6 +4285,7 @@ broken-packages:
   - opengles # failure in job https://hydra.nixos.org/build/233214966 at 2023-09-02
   - OpenGLRaw21 # failure in job https://hydra.nixos.org/build/233229407 at 2023-09-02
   - open-haddock # failure in job https://hydra.nixos.org/build/233205112 at 2023-09-02
+  - openid # https://github.com/elliottt/hsopenid/issues/15
   - openid-connect # failure in job https://hydra.nixos.org/build/233196765 at 2023-09-02
   - open-pandoc # failure in job https://hydra.nixos.org/build/233247973 at 2023-09-02
   - openpgp # failure in job https://hydra.nixos.org/build/233244438 at 2023-09-02
@@ -4526,6 +4537,7 @@ broken-packages:
   - pgvector # failure in job https://hydra.nixos.org/build/233202205 at 2023-09-02
   - phasechange # failure in job https://hydra.nixos.org/build/233254293 at 2023-09-02
   - phaser # failure in job https://hydra.nixos.org/build/233250604 at 2023-09-02
+  - phash # We cannot build this package w/o the C library from <http://www.phash.org/>.
   - phkdf # failure in job https://hydra.nixos.org/build/255669790 at 2024-04-16
   - phladiprelio-general-datatype # failure in job https://hydra.nixos.org/build/275139962 at 2024-10-21
   - phoityne # failure in job https://hydra.nixos.org/build/233195238 at 2023-09-02
@@ -5496,6 +5508,7 @@ broken-packages:
   - simplexmq # failure in job https://hydra.nixos.org/build/233223717 at 2023-09-02
   - simple-zipper # failure in job https://hydra.nixos.org/build/233210316 at 2023-09-02
   - simplistic-generics # failure in job https://hydra.nixos.org/build/233217412 at 2023-09-02
+  - sindre # horribly outdated (X11 interface changed a lot)
   - singlethongs # failure in job https://hydra.nixos.org/build/233202756 at 2023-09-02
   - singleton-dict # failure in job https://hydra.nixos.org/build/233245405 at 2023-09-02
   - singleton-typelits # failure in job https://hydra.nixos.org/build/233250877 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 287a9b66cdd7..3ac0ab064ccb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1374,6 +1374,8 @@ dont-distribute-packages:
  - fltkhs-themes
  - fluent-logger
  - fluent-logger-conduit
+ - fluid-idl-http-client
+ - fluid-idl-scotty
  - fmt-for-rio
  - foldable1
  - foldl-transduce-attoparsec
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0ad5dc18d221..d04f75f1a660 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -5638,6 +5638,8 @@ self: {
        ];
        description = "The Elm language module";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "Emping" = callPackage
@@ -98756,6 +98758,8 @@ self: {
        ];
        description = "Compile Elm code to JS within Haskell";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "elm-compiler" = callPackage
@@ -98794,6 +98798,8 @@ self: {
        ];
        description = "Values to help with elm-package, elm-make, and elm-lang.org.";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "elm-core-sources" = callPackage
@@ -98874,7 +98880,9 @@ self: {
        ];
        description = "Tool for sharing and using Elm libraries";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-get";
+       broken = true;
      }) {};
 
   "elm-hybrid" = callPackage
@@ -98930,7 +98938,9 @@ self: {
        ];
        description = "A build tool for Elm projects";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-make";
+       broken = true;
      }) {};
 
   "elm-package" = callPackage
@@ -98960,7 +98970,9 @@ self: {
        ];
        description = "Package manager for Elm libraries";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-package";
+       broken = true;
      }) {};
 
   "elm-reactor" = callPackage
@@ -98985,7 +98997,9 @@ self: {
        ];
        description = "Interactive development tool for Elm programs";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-reactor";
+       broken = true;
      }) {};
 
   "elm-repl" = callPackage
@@ -99011,7 +99025,9 @@ self: {
        ];
        description = "a REPL for Elm";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-repl";
+       broken = true;
      }) {};
 
   "elm-server" = callPackage
@@ -99031,7 +99047,9 @@ self: {
        ];
        description = "Server for developing Elm projects";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "elm-server";
+       broken = true;
      }) {};
 
   "elm-street" = callPackage
@@ -99121,6 +99139,8 @@ self: {
        ];
        description = "The Elm language Yesod compatibility module";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "elm2nix" = callPackage
@@ -111045,6 +111065,7 @@ self: {
        ];
        description = "Http Client addon for Fluid";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fluid-idl-scotty" = callPackage
@@ -111058,6 +111079,7 @@ self: {
        ];
        description = "Scotty server add-on for Fluid";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fluidsynth" = callPackage
@@ -226542,6 +226564,8 @@ self: {
        ];
        description = "An implementation of the OpenID-2.0 spec.";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "openid-connect" = callPackage
@@ -237214,6 +237238,8 @@ self: {
        testSystemDepends = [ pHash ];
        description = "Haskell bindings to pHash, the open source perceptual hash library";
        license = lib.licenses.gpl3Only;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {pHash = null;};
 
   "phatsort" = callPackage
@@ -282019,7 +282045,9 @@ self: {
        executablePkgconfigDepends = [ libXft xext ];
        description = "A programming language for simple GUIs";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "sindre";
+       broken = true;
      }) {inherit (pkgs.xorg) libXft; xext = null;};
 
   "single-tuple" = callPackage
