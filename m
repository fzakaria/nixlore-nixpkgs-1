From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] moonlight-qt: explicitly use SDL2_classic
Date: Wed, 26 Mar 2025 12:43:57 +0000
Message-ID: <393386.patch.2532c6621107@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386/commits/2532c6621107f44e0c857c7a3a0bfe01a5c52c58
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index dc57ce4678f5..48b68de0d3b2 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -6,7 +6,7 @@
   qt6,
   pkg-config,
   vulkan-headers,
-  SDL2,
+  SDL2_classic,
   SDL2_ttf,
   ffmpeg,
   libopus,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      (SDL2.override { drmSupport = stdenv.hostPlatform.isLinux; })
+      (SDL2_classic.override { drmSupport = stdenv.hostPlatform.isLinux; })
       SDL2_ttf
       ffmpeg
       libopus
