From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: disable CMAKE_COMPILE_WARNING_AS_ERROR
Date: Sat, 12 Oct 2024 13:11:49 +0000
Message-ID: <348088.patch.3362fa44d790@nixpkgs.nixlore.dev>
In-Reply-To: <348088@nixpkgs.nixlore.dev>
References: <348088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348088/commits/3362fa44d790663cdc83c9b92f360217188d2a6d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a good idea for packaging, because it will mean frequent
new build failures when compilers introduce new warnings (that they
have deliberately not made errors), or e.g. Qt deprecates some API (as
has happened in 6.8).
---
 pkgs/applications/video/obs-studio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index c7bcdfc4f75d..3499bf142ad7 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -146,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
+    "-DCMAKE_COMPILE_WARNING_AS_ERROR=OFF"
     "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
     "-Wno-dev" # kill dev warnings that are useless for packaging
     # Add support for browser source
