From: "birkhoff" <github@birkhoff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexttrace: build with go 1.22 to fix darwin build (#352581)
Date: Thu, 05 Dec 2024 04:34:51 +0000
Message-ID: <361959.patch.4499ea2a6999@nixpkgs.nixlore.dev>
In-Reply-To: <361959@nixpkgs.nixlore.dev>
References: <361959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361959/commits/4499ea2a6999790c04561930f1f4cd34e922cbb8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use go 1.22 to build nexttrace

This project is meant to be build on Go 1.22 instead of any later versions

References:
- https://github.com/nxtrace/NTrace-core/issues/270
- https://github.com/nxtrace/NTrace-core/issues/257

(cherry picked from commit e23bacc84412715346d68bcde6448fa9e46d8d16)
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
 
