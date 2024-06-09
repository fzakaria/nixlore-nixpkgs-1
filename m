From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] meson.setupHook: always set --print-errorlogs
Date: Sun, 09 Jun 2024 15:58:38 +0000
Message-ID: <318562.patch.4dec85d68b81@nixpkgs.nixlore.dev>
In-Reply-To: <318562@nixpkgs.nixlore.dev>
References: <318562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318562/commits/4dec85d68b81ed971e7f2953cfea895f0f0c0c2c
X-GitHub-Login: ChrisLynn25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the logs are discarded, unless you built with
--keep-failed.
---
 pkgs/by-name/me/meson/setup-hook.sh              | 2 +-
 pkgs/development/interpreters/emilua/default.nix | 2 --
 pkgs/development/libraries/glib/default.nix      | 2 --
 3 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 85849fbec734..3f3c7ac59fde 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -56,7 +56,7 @@ mesonCheckPhase() {
     local flagsArray=($mesonCheckFlags "${mesonCheckFlagsArray[@]}")
 
     echoCmd 'mesonCheckPhase flags' "${flagsArray[@]}"
-    meson test --no-rebuild "${flagsArray[@]}"
+    meson test --no-rebuild --print-errorlogs "${flagsArray[@]}"
 
     runHook postCheck
 }
diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index b38f952a5ba1..396164b14a89 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -99,8 +99,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   mesonCheckFlags = [
-    "--print-errorlogs"
-
     # Skipped test: libpsx
     # Known issue with no-new-privs disabled in the Nix build environment.
     "--no-suite" "libpsx"
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index e1027ab29404..4ac8b6fb9f6a 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -269,8 +269,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $PWD/glib/libglib-${librarySuffix} $out/lib/libglib-${librarySuffix}
   '';
 
-  mesonCheckFlags = [ "--print-errorlogs" ];
-
   postCheck = ''
     rm $out/lib/libgobject-${librarySuffix}
     rm $out/lib/libgio-${librarySuffix}
