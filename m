From: "Prabhat Suresh" <136004656+prabhat-suresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix for music-player - An extensible music server written in Rust
Date: Sun, 08 Sep 2024 16:40:29 +0000
Message-ID: <340548.patch.94535bb2b77a@nixpkgs.nixlore.dev>
In-Reply-To: <340548@nixpkgs.nixlore.dev>
References: <340548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340548/commits/94535bb2b77a9f2fe57a03068e2617777c640564
X-GitHub-Login: prabhat-suresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building music-player on NixOS-unstable with the latest kernel produces an error: error:

hash mismatch in fixed-output derivation '/nix/store/siy9baxwlna4j8igjfh6i85mbmxbwpki-music-player-0.2.0-alpha.14-unstable-2024-08-24-vendor.tar.gz.drv':

specified:
sha256-JmyuA5p6/7jtNuOMWuAuspYYid+dGOeollIlS0DRCIE=

got:
sha256-SjGcvrbq9zIFdMf9PkLrCa/fBsJgj+yrz/NGfvua8gE=

Replacing the specified hash with the one received should solve the issue.
---
 pkgs/by-name/mu/music-player/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
index 776486e6928c..813bb3aeeaf9 100644
--- a/pkgs/by-name/mu/music-player/package.nix
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-8C8uFnXSBalLD2MUgzzfg4ylvTVecyPJOSUri5jbvkM=";
   };
 
-  cargoHash = "sha256-JmyuA5p6/7jtNuOMWuAuspYYid+dGOeollIlS0DRCIE=";
+  cargoHash = "sha256-SjGcvrbq9zIFdMf9PkLrCa/fBsJgj+yrz/NGfvua8gE=";
 
   nativeBuildInputs =
     [
