From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] nim-atlas: migrate from nimPackages.atlas
Date: Mon, 20 Nov 2023 10:30:26 +0000
Message-ID: <268685.patch.7898c54252ce@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/7898c54252ced2b2a06a55844739ce238f375fcb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-atlas/package.nix         | 21 +++++++++++++++++
 .../nim-packages/atlas/default.nix            | 23 -------------------
 pkgs/top-level/nim-packages.nix               |  2 --
 3 files changed, 21 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ni/nim-atlas/package.nix
 delete mode 100644 pkgs/development/nim-packages/atlas/default.nix

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
new file mode 100644
index 000000000000..70b36698a72b
--- /dev/null
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -0,0 +1,21 @@
+{ lib, buildNimPackage, fetchFromGitHub, openssl }:
+
+buildNimPackage (final: prev: {
+  pname = "atlas";
+  version = "unstable-2023-09-22";
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "atlas";
+    rev = "ab22f997c22a644924c1a9b920f8ce207da9b77f";
+    hash = "sha256-TsZ8TriVuKEY9/mV6KR89eFOgYrgTqXmyv/vKu362GU=";
+  };
+  buildInputs = [ openssl ];
+  prePatch = ''
+    rm config.nims
+  ''; # never trust a .nims file
+  doCheck = false; # tests will clone repos
+  meta = final.src.meta // {
+    description = "Nim package cloner";
+    license = [ lib.licenses.mit ];
+  };
+})
diff --git a/pkgs/development/nim-packages/atlas/default.nix b/pkgs/development/nim-packages/atlas/default.nix
deleted file mode 100644
index b1c22e776ab5..000000000000
--- a/pkgs/development/nim-packages/atlas/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildNimPackage, fetchFromGitHub, openssl }:
-
-buildNimPackage (final: prev: {
-  pname = "atlas";
-  version = "unstable=2023-09-22";
-  nimBinOnly = true;
-  src = fetchFromGitHub {
-    owner = "nim-lang";
-    repo = "atlas";
-    rev = "ab22f997c22a644924c1a9b920f8ce207da9b77f";
-    hash = "sha256-TsZ8TriVuKEY9/mV6KR89eFOgYrgTqXmyv/vKu362GU=";
-  };
-  buildInputs = [ openssl ];
-  prePatch = ''
-    rm config.nims
-  ''; # never trust a .nims file
-  doCheck = false; # tests will clone repos
-  meta = final.src.meta // {
-    description = "Nim package cloner";
-    license = [ lib.licenses.mit ];
-    maintainers = with lib.maintainers; [ ehmry ];
-  };
-})
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 7efc57db3410..fce2071d5c8a 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -16,8 +16,6 @@ lib.makeScope newScope (self:
 
     asynctools = callPackage ../development/nim-packages/asynctools { };
 
-    atlas = callPackage ../development/nim-packages/atlas { };
-
     bumpy = callPackage ../development/nim-packages/bumpy { };
 
     chroma = callPackage ../development/nim-packages/chroma { };
