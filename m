From: "Jdogzz" <jerzor@pacbell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xournalpp: add icon dependency to fix crashing
Date: Mon, 15 Jul 2024 01:08:15 +0000
Message-ID: <327234.patch.90b6131b39c9@nixpkgs.nixlore.dev>
In-Reply-To: <327234@nixpkgs.nixlore.dev>
References: <327234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327234/commits/90b6131b39c99a592ec85a4bfba071aa43aa1d18
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added adwaita-icon-theme as a dependency to fix crashing.
---
 pkgs/applications/graphics/xournalpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
index 2c61584dae5a..3b3483796d4b 100644
--- a/pkgs/applications/graphics/xournalpp/default.nix
+++ b/pkgs/applications/graphics/xournalpp/default.nix
@@ -6,6 +6,7 @@
 , wrapGAppsHook3
 , pkg-config
 
+, adwaita-icon-theme
 , alsa-lib
 , binutils
 , glib
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isLinux [
       alsa-lib
     ] ++ [
+      adwaita-icon-theme
       glib
       gsettings-desktop-schemas
       gtk3
