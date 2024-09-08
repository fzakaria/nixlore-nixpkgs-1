From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.humann-unwrapped: rename to python312Packages.humann; python312Packages.humann: rename to humann
Date: Sun, 08 Sep 2024 15:38:20 +0000
Message-ID: <340539.patch.5a831c2e763a@nixpkgs.nixlore.dev>
In-Reply-To: <340539@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539/commits/5a831c2e763ac9b5d24119848f74ed80986517b2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 4 ++++
 pkgs/top-level/python-packages.nix | 4 +---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdb9a12185f0..af000fe2e1db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27718,6 +27718,10 @@ with pkgs;
 
   humanity-icon-theme = callPackage ../data/icons/humanity-icon-theme { };
 
+  humann = python3Packages.humann.override {
+    inherit humann-db;
+  };
+
   hyperscrypt-font = callPackage ../data/fonts/hyperscrypt { };
 
   ia-writer-duospace = callPackage ../data/fonts/ia-writer-duospace { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cad7f1bd9d95..d0f683126c10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5816,9 +5816,7 @@ self: super: with self; {
 
   humanize = callPackage ../development/python-modules/humanize { };
 
-  humann = callPackage ../development/python-modules/humann { };
-
-  humann-unwrapped = callPackage ../development/python-modules/humann {
+  humann = callPackage ../development/python-modules/humann {
     humann-db = null;
   };
 
