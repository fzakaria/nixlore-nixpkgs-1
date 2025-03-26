From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] theforceengine: explicitly use SDL2_classic
Date: Wed, 26 Mar 2025 12:43:56 +0000
Message-ID: <393386.patch.2f8b5d2b3906@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386/commits/2f8b5d2b39062b96d4343c5bc30db873ac1f5971
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theforceengine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
index 5135dda20a5e..6171b97e6d0d 100644
--- a/pkgs/by-name/th/theforceengine/package.nix
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  SDL2,
+  SDL2_classic,
   SDL2_image,
   rtaudio,
   rtmidi,
@@ -16,7 +16,7 @@
 }:
 let
   # package depends on SDL2main static library
-  SDL2' = SDL2.override {
+  SDL2' = SDL2_classic.override {
     withStatic = true;
   };
 in
