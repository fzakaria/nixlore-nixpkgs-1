From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgme: mark cross as broken
Date: Fri, 11 Apr 2025 06:57:31 +0000
Message-ID: <397877.patch.72833902e085@nixpkgs.nixlore.dev>
In-Reply-To: <397877@nixpkgs.nixlore.dev>
References: <397877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397877/commits/72833902e0854bc4bcec3c4d2c4357ca7b340d2b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gpgme/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 25f4e6bce303..cff9af0a918d 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -105,7 +105,10 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     # fatal error: 'QtCore/qcompare.h' file not found
-    broken = qtbase != null && stdenv.hostPlatform.isDarwin;
+    # Cross is broken because libgpg-error.dev is not built for the build platform.
+    broken =
+      qtbase != null && stdenv.hostPlatform.isDarwin
+      || !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     homepage = "https://gnupg.org/software/gpgme/index.html";
     changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgme.git;f=NEWS;hb=gpgme-${version}";
     description = "Library for making GnuPG easier to use";
