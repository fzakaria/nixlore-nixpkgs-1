From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] SDL2_sound: add update script
Date: Thu, 26 Jun 2025 14:17:37 +0000
Message-ID: <420257.patch.79c47339980b@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257/commits/79c47339980bb81041dad2ba68bb5d8e6523e314
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/SDL2_sound/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
index a3b3befb5730..39ff8c640e2a 100644
--- a/pkgs/by-name/sd/SDL2_sound/package.nix
+++ b/pkgs/by-name/sd/SDL2_sound/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   SDL2,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ SDL2 ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "SDL2 sound library";
     mainProgram = "playsound";
