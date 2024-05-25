From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libchewing: use fixed-point arguments
Date: Sat, 25 May 2024 09:07:06 +0000
Message-ID: <314538.patch.b4a64193b186@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/b4a64193b1865659360e29bdb8ffed100e98c7c7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index e40cd9ddd52e..fc86406e4891 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, sqlite, cmake }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libchewing";
   version = "0.5.1-unstable-2020-06-27";
 
@@ -22,4 +22,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.ericsagnes ];
     platforms = platforms.linux;
   };
-}
+})
