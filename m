From: =?utf-8?q?Martin_L=C3=B6per?= <martin.loeper@nesto-software.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix: statically compile docker-slim go binaries
Date: Sat, 11 Jan 2025 20:41:58 +0000
Message-ID: <373029.patch.ca5df65cebab@nixpkgs.nixlore.dev>
In-Reply-To: <373029@nixpkgs.nixlore.dev>
References: <373029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373029/commits/ca5df65cebabb3c084b202e02137189fd2658f27
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-slim/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index 20fa9f7faf31..d094609f06f4 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -1,8 +1,8 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeBinaryWrapper,
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, makeBinaryWrapper
+,
 }:
 
 buildGoModule rec {
@@ -18,6 +18,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  env.CGO_ENABLED = 0;
+
   subPackages = [
     "cmd/slim"
     "cmd/slim-sensor"
