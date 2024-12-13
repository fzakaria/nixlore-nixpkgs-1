From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lomiri.lomiri-session: Force xdg-user-dirs-update to be run
Date: Fri, 13 Dec 2024 16:12:13 +0000
Message-ID: <364958.patch.4b3bdd486aac@nixpkgs.nixlore.dev>
In-Reply-To: <364958@nixpkgs.nixlore.dev>
References: <364958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364958/commits/4b3bdd486aac8dd3494dd4ff8736fcf7f6e56e12
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mediascanner2 expects xdg-user-dirs to be set up properly, otherwise its g_get_user_special_dir() calls fail.

Lomiri, by itself, doesn't seem to ensure this by default, so hack in a call of this.
---
 pkgs/desktops/lomiri/data/lomiri-session/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
index 960fb2794c84..fdc7b90ad875 100644
--- a/pkgs/desktops/lomiri/data/lomiri-session/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
@@ -13,6 +13,7 @@
   makeWrapper,
   pkg-config,
   systemd,
+  xdg-user-dirs,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -34,6 +35,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     substituteInPlace systemd/CMakeLists.txt \
       --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
+
+    # Inject a call to xdg-user-dirs-update, so when mediascanner2 launches, it can actually scan for files
+    substituteInPlace desktop/dm-lomiri-session.in \
+      --replace-fail '@CMAKE_INSTALL_FULL_LIBEXECDIR@/lomiri-session/run-systemd-session' '${lib.getExe' xdg-user-dirs "xdg-user-dirs-update"} && @CMAKE_INSTALL_FULL_LIBEXECDIR@/lomiri-session/run-systemd-session'
   '';
 
   nativeBuildInputs = [
