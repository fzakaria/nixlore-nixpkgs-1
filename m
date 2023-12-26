From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dosbox-staging: split dependencies according to platform
Date: Tue, 26 Dec 2023 16:55:21 +0000
Message-ID: <276944.patch.2804b0cfd696@nixpkgs.nixlore.dev>
In-Reply-To: <276944@nixpkgs.nixlore.dev>
References: <276944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276944/commits/2804b0cfd69668854eae6cfbb80dab9b15368273
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Linux-only:
  - alsa-lib
---
 pkgs/by-name/do/dosbox-staging/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index fca2cf421044..8048bfad2ad8 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    alsa-lib
     fluidsynth
     glib
     iir1
@@ -87,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_image
     SDL2_net
     speexdsp
+  ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib
   ];
 
   desktopItems = [
