From: "Wilfried Chauveau" <wilfried.chauveau@ithinuel.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstatgrab: enable building saidar by default
Date: Tue, 01 Apr 2025 19:35:55 +0000
Message-ID: <395259.patch.003e0927f456@nixpkgs.nixlore.dev>
In-Reply-To: <395259@nixpkgs.nixlore.dev>
References: <395259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395259/commits/003e0927f456345e0142b955e54ce1397b37b7a6
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libstatgrab/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libstatgrab/default.nix b/pkgs/development/libraries/libstatgrab/default.nix
index 3dd55d1e690a..ad068d483200 100644
--- a/pkgs/development/libraries/libstatgrab/default.nix
+++ b/pkgs/development/libraries/libstatgrab/default.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchurl,
+  withSaidar ? true,
   IOKit,
+  ncurses,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +16,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-VoiqSmhVR9cXSoo3PqnY7pJ+dm48wwK97jRSPCxdbBE=";
   };
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin IOKit;
+  buildInputs =
+    (lib.optional stdenv.hostPlatform.isDarwin IOKit) ++ (lib.optional withSaidar ncurses);
 
   meta = with lib; {
     homepage = "https://www.i-scream.org/libstatgrab/";
