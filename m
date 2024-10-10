From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcr_4: add systemdSupport option
Date: Thu, 10 Oct 2024 15:15:01 +0000
Message-ID: <347751.patch.c88234e97b47@nixpkgs.nixlore.dev>
In-Reply-To: <347751@nixpkgs.nixlore.dev>
References: <347751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347751/commits/c88234e97b470f44f85af6541b5a479623391db9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7f2a6f17fccf ("xdg-desktop-portal-gtk: Enable all default
portals unconditionally"), building gcr_4 is necessary to build
xdg-desktop-portal-gtk, but it wasn't possible for systems that can't
use systemd.

I've called the option "systemdSupport" for consistency with gcr (3)'s
equivalent option.
---
 pkgs/development/libraries/gcr/4.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
index dd860d0bc700..b99c5f9eaa49 100644
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -22,6 +22,7 @@
 , gnome
 , python3
 , shared-mime-info
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
 }:
 
 stdenv.mkDerivation rec {
@@ -56,8 +57,9 @@ stdenv.mkDerivation rec {
     pango
     libsecret
     openssh
-    systemd
     gtk4
+  ] ++ lib.optionals systemdSupport [
+    systemd
   ];
 
   propagatedBuildInputs = [
@@ -74,6 +76,7 @@ stdenv.mkDerivation rec {
     # https://github.com/NixOS/nixpkgs/issues/140824
     "-Dssh_agent=false"
     "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
+    (lib.mesonEnable "systemd" systemdSupport)
   ];
 
   doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
