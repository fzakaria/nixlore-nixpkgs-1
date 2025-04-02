From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] mlt: add missing libX11
Date: Wed, 02 Apr 2025 14:20:31 +0000
Message-ID: <395499.patch.275445ecc0c9@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/275445ecc0c9242b70510bef9c005d11e1790b16
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mlt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
index 75355eb4c4c9..5053e998158c 100644
--- a/pkgs/development/libraries/mlt/default.nix
+++ b/pkgs/development/libraries/mlt/default.nix
@@ -14,6 +14,7 @@
   libsamplerate,
   libvorbis,
   libxml2,
+  libX11,
   makeWrapper,
   movit,
   opencv4,
@@ -109,9 +110,11 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals enableSDL1 [
       SDL
+      libX11
     ]
     ++ lib.optionals enableSDL2 [
       SDL2
+      libX11
     ];
 
   outputs = [
