From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] nimlsp: build with lockfile
Date: Mon, 20 Nov 2023 10:30:28 +0000
Message-ID: <268685.patch.696c8af16a51@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/696c8af16a5168535df415a2513b783c2ff758a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlsp/lock.json              | 40 ++++++++++++++++
 pkgs/by-name/ni/nimlsp/package.nix            | 46 +++++++++++++++++++
 .../development/tools/misc/nimlsp/default.nix | 34 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 86 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ni/nimlsp/lock.json
 create mode 100644 pkgs/by-name/ni/nimlsp/package.nix
 delete mode 100644 pkgs/development/tools/misc/nimlsp/default.nix

diff --git a/pkgs/by-name/ni/nimlsp/lock.json b/pkgs/by-name/ni/nimlsp/lock.json
new file mode 100644
index 000000000000..ae1aea4af6dc
--- /dev/null
+++ b/pkgs/by-name/ni/nimlsp/lock.json
@@ -0,0 +1,40 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "ast_pattern_matching"
+      ],
+      "path": "/nix/store/b4rlaqmh5cm1yk62w8ij05swgdc9n5xq-source",
+      "ref": "master",
+      "rev": "eb8b99d595517fd5d41ccc954edb896267f2db78",
+      "sha256": "13l1qracvcyykjkmgl6zla960yayj1ka6y983wxp6z8fpwb25wn0",
+      "srcDir": "src",
+      "url": "https://github.com/nim-lang/ast-pattern-matching/archive/eb8b99d595517fd5d41ccc954edb896267f2db78.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "asynctools"
+      ],
+      "path": "/nix/store/7hkns6lb477pnpyzkj2cq8q10shbshwn-source",
+      "ref": "master",
+      "rev": "a1a17d06713727d97810cad291e29dd7c672738f",
+      "sha256": "160h0k26f7xd5fbblc2l29d19ndgixb3aand3j5adrdbkkqhlgz0",
+      "srcDir": "",
+      "url": "https://github.com/cheatfate/asynctools/archive/a1a17d06713727d97810cad291e29dd7c672738f.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "jsonschema"
+      ],
+      "path": "/nix/store/f9yjcyrvkz9rk1871377hkzlv9rq1x3b-source",
+      "ref": "packedjson",
+      "rev": "40208614ea3758e05ea39ab090de258046f99cb3",
+      "sha256": "12rli1qsx3hsldbs08qphcajh3nbv7hbclsygjacmxxc8im1y5m0",
+      "srcDir": "src",
+      "url": "https://github.com/PMunch/jsonschema/archive/40208614ea3758e05ea39ab090de258046f99cb3.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix
new file mode 100644
index 000000000000..589e08290d58
--- /dev/null
+++ b/pkgs/by-name/ni/nimlsp/package.nix
@@ -0,0 +1,46 @@
+{ lib, buildNimPackage, fetchFromGitHub, srcOnly, nim-unwrapped-1 }:
+
+buildNimPackage (finalAttrs: {
+  pname = "nimlsp";
+  version = "0.4.4";
+
+  requiredNimVersion = 1;
+
+  src = fetchFromGitHub {
+    owner = "PMunch";
+    repo = "nimlsp";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-Z67iKlL+dnRbxdFt/n/fsUcb2wpZwzPpL/G29jfCaMY=";
+  };
+
+  lockFile = ./lock.json;
+
+  buildInputs =
+    let
+      # Needs this specific version to build.
+      jsonSchemaSrc = fetchFromGitHub {
+        owner = "PMunch";
+        repo = "jsonschema";
+        rev = "7b41c03e3e1a487d5a8f6b940ca8e764dc2cbabf";
+        sha256 = "1js64jqd854yjladxvnylij4rsz7212k31ks541pqrdzm6hpblbz";
+      };
+    in
+    [ jsonSchemaSrc ];
+
+  nimFlags = [
+    "--threads:on"
+    "-d:explicitSourcePath=${srcOnly nim-unwrapped-1}"
+    "-d:tempDir=/tmp"
+  ];
+
+  nimDefines = [ "nimcore" "nimsuggest" "debugCommunication" "debugLogging" ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Language Server Protocol implementation for Nim";
+    homepage = "https://github.com/PMunch/nimlsp";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.marsam ];
+  };
+})
diff --git a/pkgs/development/tools/misc/nimlsp/default.nix b/pkgs/development/tools/misc/nimlsp/default.nix
deleted file mode 100644
index 5a00d1029ec1..000000000000
--- a/pkgs/development/tools/misc/nimlsp/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, nimPackages, fetchFromGitHub, srcOnly, nim }:
-
-nimPackages.buildNimPackage rec {
-  pname = "nimlsp";
-  version = "0.4.4";
-  nimBinOnly = true;
-
-  src = fetchFromGitHub {
-    owner = "PMunch";
-    repo = "nimlsp";
-    rev = "v${version}";
-    sha256 = "sha256-Z67iKlL+dnRbxdFt/n/fsUcb2wpZwzPpL/G29jfCaMY=";
-  };
-
-  buildInputs = with nimPackages; [ jsonschema asynctools ];
-
-  nimFlags = [
-    "--threads:on"
-    "-d:explicitSourcePath=${srcOnly nimPackages.nim.passthru.nim}"
-    "-d:tempDir=/tmp"
-  ];
-
-  nimDefines = [ "nimcore" "nimsuggest" "debugCommunication" "debugLogging" ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Language Server Protocol implementation for Nim";
-    homepage = "https://github.com/PMunch/nimlsp";
-    license = licenses.mit;
-    platforms = nim.meta.platforms;
-    maintainers = [ maintainers.marsam ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 439b214fe94a..2957d91b73b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16799,8 +16799,6 @@ with pkgs;
   buildNimPackage = callPackage ../development/compilers/nim/build-nim-package.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
 
-  nimlsp = callPackage ../development/tools/misc/nimlsp { };
-
   neko = callPackage ../development/compilers/neko { };
 
   nextpnr = callPackage ../development/compilers/nextpnr { };
