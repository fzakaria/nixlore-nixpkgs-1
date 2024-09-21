From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gromit-mpx: use specific dependencies directly in package definition
Date: Sat, 21 Sep 2024 16:49:07 +0000
Message-ID: <343538.patch.72856321d7b1@nixpkgs.nixlore.dev>
In-Reply-To: <343538@nixpkgs.nixlore.dev>
References: <343538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343538/commits/72856321d7b1e810d679067cf5ce1c39e200eb4b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gromit-mpx/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix            | 5 +----
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/graphics/gromit-mpx/default.nix b/pkgs/tools/graphics/gromit-mpx/default.nix
index d5f7bb3ab7c3..9512275d6a7e 100644
--- a/pkgs/tools/graphics/gromit-mpx/default.nix
+++ b/pkgs/tools/graphics/gromit-mpx/default.nix
@@ -4,10 +4,10 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  gtk,
+  gtk3,
   glib,
   pcre,
-  libappindicator,
+  libappindicator-gtk3,
   libpthreadstubs,
   xorg,
   libxkbcommon,
@@ -36,10 +36,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk
+    gtk3
     glib
     pcre
-    libappindicator
+    libappindicator-gtk3
     libpthreadstubs
     xorg.libXdmcp
     libxkbcommon
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72a2be0f2dff..77fe94b6cce0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8253,10 +8253,7 @@ with pkgs;
 
   groff = callPackage ../tools/text/groff { };
 
-  gromit-mpx = callPackage ../tools/graphics/gromit-mpx {
-    gtk = gtk3;
-    libappindicator = libappindicator-gtk3;
-  };
+  gromit-mpx = callPackage ../tools/graphics/gromit-mpx { };
 
   gron = callPackage ../development/tools/gron { };
 
