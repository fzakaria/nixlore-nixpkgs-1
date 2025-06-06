From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Fri, 06 Jun 2025 10:57:02 +0000
Message-ID: <414495.patch.4e238e4aa894@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495/commits/4e238e4aa894a139332b3d496a54f35a71180d5c
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #414208 by downgrading version of TLS library
used to compile executables.

See upstream issue for more context https://github.com/elm/compiler/pull/2325
---
 .../compilers/elm/packages/ghc9_6/default.nix |  4 +
 .../elm/packages/ghc9_6/tls-1.9.0.nix         | 79 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_6/tls-1.9.0.nix

diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
index c9ad34e70a81..e3e030c7610d 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
@@ -38,6 +38,10 @@ pkgs.haskell.packages.ghc96.override {
 
         inherit fetchElmDeps;
         elmVersion = elmPkgs.elm.version;
+
+        # Fix TLS issues
+        # see https://github.com/elm/compiler/pull/2325
+        tls = self.callPackage ./tls-1.9.0.nix { };
       };
     in
     elmPkgs
diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/tls-1.9.0.nix b/pkgs/development/compilers/elm/packages/ghc9_6/tls-1.9.0.nix
new file mode 100644
index 000000000000..e7d5acd58026
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_6/tls-1.9.0.nix
@@ -0,0 +1,79 @@
+{
+  mkDerivation,
+  asn1-encoding,
+  asn1-types,
+  async,
+  base,
+  bytestring,
+  cereal,
+  crypton,
+  crypton-x509,
+  crypton-x509-store,
+  crypton-x509-validation,
+  data-default-class,
+  gauge,
+  hourglass,
+  lib,
+  memory,
+  mtl,
+  network,
+  QuickCheck,
+  tasty,
+  tasty-quickcheck,
+  transformers,
+  unix-time,
+}:
+mkDerivation {
+  pname = "tls";
+  version = "1.9.0";
+  sha256 = "5605b9cbe0903b100e9de72800641453f74bf5dade6176dbe10b34ac9353433e";
+  libraryHaskellDepends = [
+    asn1-encoding
+    asn1-types
+    async
+    base
+    bytestring
+    cereal
+    crypton
+    crypton-x509
+    crypton-x509-store
+    crypton-x509-validation
+    data-default-class
+    memory
+    mtl
+    network
+    transformers
+    unix-time
+  ];
+  testHaskellDepends = [
+    asn1-types
+    async
+    base
+    bytestring
+    crypton
+    crypton-x509
+    crypton-x509-validation
+    data-default-class
+    hourglass
+    QuickCheck
+    tasty
+    tasty-quickcheck
+  ];
+  benchmarkHaskellDepends = [
+    asn1-types
+    async
+    base
+    bytestring
+    crypton
+    crypton-x509
+    crypton-x509-validation
+    data-default-class
+    gauge
+    hourglass
+    QuickCheck
+    tasty-quickcheck
+  ];
+  homepage = "https://github.com/haskell-tls/hs-tls";
+  description = "TLS/SSL protocol native implementation (Server and Client)";
+  license = lib.licenses.bsd3;
+}
