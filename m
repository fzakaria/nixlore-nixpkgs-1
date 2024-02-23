From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentype-sanitizer: Build with C++14 instead of C++11.
Date: Fri, 23 Feb 2024 16:29:40 +0000
Message-ID: <290922.patch.9f23f84e6651@nixpkgs.nixlore.dev>
In-Reply-To: <290922@nixpkgs.nixlore.dev>
References: <290922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290922/commits/9f23f84e66511210783e0d74ec3a4fe7e68aaee6
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for compatibility with newer versions of gtest.
---
 pkgs/by-name/op/opentype-sanitizer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opentype-sanitizer/package.nix b/pkgs/by-name/op/opentype-sanitizer/package.nix
index 2e7e7e62180e..00d61a6b32d6 100644
--- a/pkgs/by-name/op/opentype-sanitizer/package.nix
+++ b/pkgs/by-name/op/opentype-sanitizer/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gsNMPNPcfHyOgjJnIrJ5tLYHbCfIfTowEhcaGOUPb2Q=";
   };
 
+  mesonFlags = [ "-Dcpp_std=c++14" ];
+
   buildInputs = [
     freetype
     gtest
