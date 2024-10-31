From: "birkhoff" <github@birkhoff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use go 1.22 to build nexttrace
Date: Thu, 31 Oct 2024 11:06:01 +0000
Message-ID: <352581.patch.8dc2074bf3d8@nixpkgs.nixlore.dev>
In-Reply-To: <352581@nixpkgs.nixlore.dev>
References: <352581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352581/commits/8dc2074bf3d82d3fd86409453c4082ac540fcd69
X-GitHub-Login: birkhofflee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project is meant to be build on Go 1.22 instead of any later versions

References:
- https://github.com/nxtrace/NTrace-core/issues/270
- https://github.com/nxtrace/NTrace-core/issues/257
---
 pkgs/by-name/ne/nexttrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index f3051ba451f2..f82444e68feb 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGo122Module, fetchFromGitHub }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "nexttrace";
   version = "1.3.5";
 
