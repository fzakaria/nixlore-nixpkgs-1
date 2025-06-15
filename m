From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] barebox: support version/src arguments
Date: Sun, 15 Jun 2025 15:20:39 +0000
Message-ID: <416994.patch.c97ec3340203@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/c97ec3340203c9a9f19b3e5cd231646a2f877946
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as U-boot, makes it easier for implementors to support different
versions and sources.
---
 pkgs/misc/barebox/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index 65f05d7a8086..2f9174937c70 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -13,8 +13,16 @@
 }:
 
 let
+  defaultVersion = "2026.06.1";
+  defaultSrc = fetchurl {
+    url = "https://www.barebox.org/download/barebox-${defaultVersion}.tar.bz2";
+    sha256 = "sha256-h1KzdSgZ7EqvhIodBt8FJCpklUUl+xW2zwezw91+vX8=";
+  };
+
   buildBarebox = lib.makeOverridable (
     {
+      version ? null,
+      src ? null,
       filesToInstall,
       installDir ? "$out",
       defconfig,
@@ -24,12 +32,8 @@ let
     stdenv.mkDerivation (finalAttrs: {
       pname = "barebox-${defconfig}";
 
-      version = "2026.06.1";
-
-      src = fetchurl {
-        url = "https://www.barebox.org/download/barebox-${finalAttrs.version}.tar.bz2";
-        sha256 = "sha256-h1KzdSgZ7EqvhIodBt8FJCpklUUl+xW2zwezw91+vX8=";
-      };
+      version = if version == null then defaultVersion else version;
+      src = if src == null then defaultSrc else src;
 
       postPatch = ''
         patchShebangs scripts
