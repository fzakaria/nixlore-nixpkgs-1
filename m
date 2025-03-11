From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "glusterfs: also apply hack"
Date: Tue, 11 Mar 2025 15:47:31 +0000
Message-ID: <389009.patch.cfb15c65204b@nixpkgs.nixlore.dev>
In-Reply-To: <389009@nixpkgs.nixlore.dev>
References: <389009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389009/commits/cfb15c65204bcee4539e2bc6dcde197aa57ad95a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8503e5613fad9f08f5090212ead1357899d8a71f.
---
 pkgs/by-name/gl/glusterfs/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/gl/glusterfs/package.nix b/pkgs/by-name/gl/glusterfs/package.nix
index 7122f77bf640..7c367cd2ad09 100644
--- a/pkgs/by-name/gl/glusterfs/package.nix
+++ b/pkgs/by-name/gl/glusterfs/package.nix
@@ -159,12 +159,6 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
   ];
 
-  # FIXME: ugly hack for https://github.com/NixOS/nixpkgs/pull/389009
-  postConfigure = ''
-    substituteInPlace libtool \
-      --replace 'for search_ext in .la $std_shrext .so .a' 'for search_ext in $std_shrext .so .a'
-  '';
-
   nativeBuildInputs = [
     autoconf
     automake
