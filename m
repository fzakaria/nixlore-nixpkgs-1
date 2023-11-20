From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] base45: migrate from nimPackages
Date: Mon, 20 Nov 2023 10:30:24 +0000
Message-ID: <268685.patch.b971f10b1bc4@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/b971f10b1bc48516505bc1d69702e5c5ec8aa5ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base45/package.nix             | 18 ++++++++++++++++++
 .../nim-packages/base45/default.nix            | 18 ------------------
 pkgs/top-level/nim-packages.nix                |  2 --
 3 files changed, 18 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/ba/base45/package.nix
 delete mode 100644 pkgs/development/nim-packages/base45/default.nix

diff --git a/pkgs/by-name/ba/base45/package.nix b/pkgs/by-name/ba/base45/package.nix
new file mode 100644
index 000000000000..3a9b53cc31af
--- /dev/null
+++ b/pkgs/by-name/ba/base45/package.nix
@@ -0,0 +1,18 @@
+{ lib, buildNimPackage, fetchFromSourcehut }:
+
+buildNimPackage (finalAttrs: {
+  pname = "base45";
+  version = "20230124";
+  src = fetchFromSourcehut {
+    owner = "~ehmry";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-9he+14yYVGt2s1IuRLPRsv23xnJzERkWRvIHr3PxFYk=";
+  };
+  meta = finalAttrs.src.meta // {
+    description = "Base45 library for Nim";
+    license = lib.licenses.unlicense;
+    mainProgram = finalAttrs.pname;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
diff --git a/pkgs/development/nim-packages/base45/default.nix b/pkgs/development/nim-packages/base45/default.nix
deleted file mode 100644
index 349508445953..000000000000
--- a/pkgs/development/nim-packages/base45/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib, buildNimPackage, fetchFromSourcehut }:
-
-buildNimPackage rec {
-  pname = "base45";
-  version = "20230124";
-  src = fetchFromSourcehut {
-    owner = "~ehmry";
-    repo = pname;
-    rev = version;
-    hash = "sha256-9he+14yYVGt2s1IuRLPRsv23xnJzERkWRvIHr3PxFYk=";
-  };
-  meta = src.meta // {
-    description = "Base45 library for Nim";
-    license = lib.licenses.unlicense;
-    mainProgram = pname;
-    maintainers = with lib.maintainers; [ ehmry ];
-  };
-}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index d52fae1d72ee..e815f876fdbd 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -18,8 +18,6 @@ lib.makeScope newScope (self:
 
     atlas = callPackage ../development/nim-packages/atlas { };
 
-    base45 = callPackage ../development/nim-packages/base45 { };
-
     bumpy = callPackage ../development/nim-packages/bumpy { };
 
     chroma = callPackage ../development/nim-packages/chroma { };
