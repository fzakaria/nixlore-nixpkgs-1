From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren: 0.5.2 -> 0.5.3, bootstrap from 0.4.5
Date: Thu, 13 Feb 2025 23:22:45 +0000
Message-ID: <381895.patch.8d475e241bb8@nixpkgs.nixlore.dev>
In-Reply-To: <381895@nixpkgs.nixlore.dev>
References: <381895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381895/commits/8d475e241bb81e99ee0d46cb0f1dd7cc519f7693
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gren/bootstrap/default.nix    |  67 ++++++++++
 .../gr/gren/bootstrap/src/package-lock.json   |  21 ++++
 .../gr/gren/bootstrap/src/package.json        |   5 +
 pkgs/by-name/gr/gren/generated-package.nix    |  34 ++----
 pkgs/by-name/gr/gren/package.nix              | 115 ++++++++++++++++--
 5 files changed, 210 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/gr/gren/bootstrap/default.nix
 create mode 100644 pkgs/by-name/gr/gren/bootstrap/src/package-lock.json
 create mode 100644 pkgs/by-name/gr/gren/bootstrap/src/package.json

diff --git a/pkgs/by-name/gr/gren/bootstrap/default.nix b/pkgs/by-name/gr/gren/bootstrap/default.nix
new file mode 100644
index 000000000000..04322cef9c39
--- /dev/null
+++ b/pkgs/by-name/gr/gren/bootstrap/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  runCommand,
+  makeWrapper,
+}:
+
+let
+
+  version = "0.4.5";
+  fetchBootstrapBin =
+    { bin, hash }:
+    fetchurl {
+      url = "https://github.com/gren-lang/compiler/releases/download/${version}/${bin}";
+      inherit hash;
+    };
+
+  bootstrapBinaries = {
+    "x86_64-linux" = fetchBootstrapBin {
+      bin = "gren_linux";
+      hash = "sha256-et5EKG/Z/kiuTKfIyyTf5lKgU6SAPy47itUOn657W+s=";
+    };
+    # TODO: x86_64-darwin, aarch64-darwin
+  };
+
+  rawBinary = bootstrapBinaries.${stdenv.hostPlatform.system};
+
+  backend = runCommand "gren-backend" { meta.mainProgram = "gren"; } ''
+    install -Dm755 ${rawBinary} $out/bin/gren
+  '';
+in
+stdenv.mkDerivation rec {
+  pname = "gren-bootstrap-npm";
+  inherit version;
+
+  src = ./src;
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-HxMqoN1NtCCplxDaBP1uWM4P364K0/MRSo6zAuSZLIE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+    makeWrapper
+  ];
+
+  buildInputs = [ nodejs ];
+
+  installPhase = ''
+    mkdir -p $out/share/gren-bootstrap
+    cp -r node_modules $out/share/gren-bootstrap
+    makeWrapper $out/share/gren-bootstrap/node_modules/.bin/gren $out/bin/gren \
+      --set GREN_BIN ${lib.getExe backend}
+  '';
+
+  passthru = {
+    inherit backend;
+  };
+}
diff --git a/pkgs/by-name/gr/gren/bootstrap/src/package-lock.json b/pkgs/by-name/gr/gren/bootstrap/src/package-lock.json
new file mode 100644
index 000000000000..530a4d55ba46
--- /dev/null
+++ b/pkgs/by-name/gr/gren/bootstrap/src/package-lock.json
@@ -0,0 +1,21 @@
+{
+  "name": "bootstrap",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "gren-lang": "^0.4.5"
+      }
+    },
+    "node_modules/gren-lang": {
+      "version": "0.4.5",
+      "resolved": "https://registry.npmjs.org/gren-lang/-/gren-lang-0.4.5.tgz",
+      "integrity": "sha512-++hR3fUqPNA59iMgqMDRKQW2NsoeXhx31kUjuJlUB9AUlBa3bvrfpFiiNprU4UHQF7fA/5eSctHQ9U+V5vAg4A==",
+      "license": "BSD-3-Clause",
+      "bin": {
+        "gren": "index.js"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/gr/gren/bootstrap/src/package.json b/pkgs/by-name/gr/gren/bootstrap/src/package.json
new file mode 100644
index 000000000000..22329bb36a63
--- /dev/null
+++ b/pkgs/by-name/gr/gren/bootstrap/src/package.json
@@ -0,0 +1,5 @@
+{
+  "dependencies": {
+    "gren-lang": "^0.4.5"
+  }
+}
diff --git a/pkgs/by-name/gr/gren/generated-package.nix b/pkgs/by-name/gr/gren/generated-package.nix
index 6906bbb6b636..c5d65c0ee5f6 100644
--- a/pkgs/by-name/gr/gren/generated-package.nix
+++ b/pkgs/by-name/gr/gren/generated-package.nix
@@ -21,7 +21,6 @@
   indexed-traversable,
   lib,
   mtl,
-  prettyprint-avh4,
   process,
   raw-strings-qq,
   scientific,
@@ -32,16 +31,16 @@
 }:
 mkDerivation {
   pname = "gren";
-  version = "0.5.2";
+  version = "0.5.3";
   src = fetchgit {
     url = "https://github.com/gren-lang/compiler.git";
-    sha256 = "1mksfma6c1dn091ab4x794hs71v44bx294wbn80qfc5kgrrl5lf4";
-    rev = "ee19481f5715b78cad8be09e29e56dcb82d65f4f";
+    sha256 = "1kav6cw4m4ir5qghwv104f140qq25hj060yz1ijq72ia4yfx63cr";
+    rev = "94e8dcbaabeca498417414e6b3ae7b706917073f";
     fetchSubmodules = true;
   };
   isLibrary = false;
   isExecutable = true;
-  executableHaskellDepends = [
+  libraryHaskellDepends = [
     ansi-terminal
     ansi-wl-pprint
     base
@@ -57,7 +56,6 @@ mkDerivation {
     haskeline
     indexed-traversable
     mtl
-    prettyprint-avh4
     process
     raw-strings-qq
     scientific
@@ -66,33 +64,19 @@ mkDerivation {
     utf8-string
     vector
   ];
+  executableHaskellDepends = [
+    base
+    bytestring
+  ];
   testHaskellDepends = [
-    ansi-terminal
-    ansi-wl-pprint
     base
-    base64-bytestring
-    binary
     bytestring
-    containers
-    directory
-    edit-distance
-    filelock
-    filepath
-    ghc-prim
-    haskeline
     hspec
-    indexed-traversable
-    mtl
-    prettyprint-avh4
-    process
-    raw-strings-qq
-    scientific
     text
-    time
     utf8-string
-    vector
   ];
   testToolDepends = [ hspec-discover ];
+  doHaddock = false;
   jailbreak = true;
   homepage = "https://gren-lang.org";
   description = "The `gren` command line interface";
diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
index aea0293fe2ea..5ca0950156e8 100644
--- a/pkgs/by-name/gr/gren/package.nix
+++ b/pkgs/by-name/gr/gren/package.nix
@@ -1,21 +1,122 @@
 {
   lib,
-  haskell,
+  callPackage,
   haskellPackages,
+  fetchFromGitHub,
+  buildNpmPackage,
+  git,
+  makeWrapper,
 }:
 
 let
-  inherit (haskell.lib.compose) overrideCabal;
+  bootstrap = callPackage ./bootstrap { };
 
-  raw-pkg = (haskellPackages.callPackage ./generated-package.nix { }).overrideScope (
+  backend = (haskellPackages.callPackage ./generated-package.nix { }).overrideScope (
     final: prev: {
       ansi-wl-pprint = final.ansi-wl-pprint_0_6_9;
     }
   );
 
-  overrides = {
+  fetchGrenDep =
+    {
+      owner,
+      repo,
+      rev,
+      hash,
+    }:
+    fetchFromGitHub {
+      name = "${owner}-${repo}-${rev}";
+      leaveDotGit = true; # required for kernel code checks
+      inherit
+        owner
+        repo
+        rev
+        hash
+        ;
+    };
+
+  deps = [
+    (fetchGrenDep {
+      owner = "gren-lang";
+      repo = "core";
+      rev = "5.1.1";
+      hash = "sha256-vAHugCOS5icJ9l2ty18m7mwIRtGRG3G9QH4n/G+Wty4=";
+    })
+    (fetchGrenDep {
+      owner = "gren-lang";
+      repo = "node";
+      rev = "4.2.1";
+      hash = "sha256-Eevh5YJ4seRvmFM7sizAOAF7laQRCD7w5BNVKQmoSf4=";
+    })
+    (fetchGrenDep {
+      owner = "gren-lang";
+      repo = "compiler-node";
+      rev = "1.0.2";
+      hash = "sha256-55O88e4AWsaudwVettyoWBiwU/7vM+X5kl6556HFWJ8=";
+    })
+    (fetchGrenDep {
+      owner = "gren-lang";
+      repo = "url";
+      rev = "4.0.0";
+      hash = "sha256-y6taMjX/PJsUejs8QxdXcqZO0WxCMSwWaiQlRbtr6ik=";
+    })
+  ];
+
+in
+
+buildNpmPackage {
+  pname = "gren";
+  inherit (backend) version src;
+
+  nativeBuildInputs = [
+    bootstrap
+    git
+    makeWrapper
+  ];
+
+  postPatch = ''
+    # use out own bootstrap binary instead of trying to download it here
+    substituteInPlace package.json \
+      --replace-fail 'npx --package=gren-lang@0.4.5 --yes -- gren ' 'gren '
+  '';
+
+  npmDepsHash = "sha256-KmJ1ImfPLbiXvAXQms3OhWMSuT9tNrFLf4ozUBfvY2U=";
+
+  postConfigure = ''
+    export HOME=$(mktemp -d)
+    pkgsDir="$HOME"/.cache/gren/${bootstrap.version}/packages
+
+    mkdir -p "$pkgsDir"
+
+    ${lib.concatMapStringsSep "\n" (dep: ''
+      mkdir -p "$pkgsDir"/${dep.owner}/${dep.repo}
+      cp -r ${dep} "$pkgsDir"/${dep.owner}/${dep.repo}/${dep.rev}
+
+      pushd "$pkgsDir"/${dep.owner}/${dep.repo}/${dep.rev}
+
+      chmod -R u+w .
+      git add . # why are things not added by default, wtf???
+
+      popd
+
+    '') deps}
+
+  '';
+
+  npmBuildScript = "prepublishOnly";
+
+  postInstall = ''
+    wrapProgram $out/bin/gren --set GREN_BIN ${lib.getExe backend}
+  '';
+
+  passthru = {
+    inherit bootstrap backend deps;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    inherit (backend.meta) description homepage license;
+    mainProgram = "gren";
     maintainers = with lib.maintainers; [ tomasajt ];
-    passthru.updateScript = ./update.sh;
   };
-in
-overrideCabal overrides raw-pkg
+}
