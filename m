From: "Ondrej Telka" <me@ondt.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtrlock-pam: python2 -> python3
Date: Sun, 27 Oct 2024 11:26:34 +0000
Message-ID: <351629.patch.c58ef65a1be6@nixpkgs.nixlore.dev>
In-Reply-To: <351629@nixpkgs.nixlore.dev>
References: <351629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351629/commits/c58ef65a1be68b5d35c1fe24595c9eaadbd3f2e7
X-GitHub-Login: ondt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/xtrlock-pam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/screensavers/xtrlock-pam/default.nix b/pkgs/misc/screensavers/xtrlock-pam/default.nix
index 25ac90175914..7c3bba246cb7 100644
--- a/pkgs/misc/screensavers/xtrlock-pam/default.nix
+++ b/pkgs/misc/screensavers/xtrlock-pam/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, python2, pkg-config, pam, xorg }:
+{ lib, stdenv, fetchFromGitHub, python39, pkg-config, pam, xorg }:
 
 stdenv.mkDerivation {
   pname = "xtrlock-pam";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ python2 pam xorg.libX11 ];
+  buildInputs = [ python39 pam xorg.libX11 ];
 
   configurePhase = ''
     substituteInPlace .config/options.py --replace /usr/include/security/pam_appl.h ${pam}/include/security/pam_appl.h
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/aanatoly/xtrlock-pam";
     description = "PAM based X11 screen locker";
     license = "unknown";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ondt ];
     platforms = with lib.platforms; linux;
   };
 }
