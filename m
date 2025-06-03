From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpx-animator: init at 1.8.2
Date: Tue, 03 Jun 2025 02:30:45 +0000
Message-ID: <409600.c2933155191@nixpkgs.nixlore.dev>
In-Reply-To: <409600@nixpkgs.nixlore.dev>
References: <409600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409600#issuecomment-2933155191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review 2 for pr 409600
- Replace `stdenv` with `stdenvNoCC`.

```patch
diff --git a/pkgs/by-name/gp/gpx-animator/package.nix b/pkgs/by-name/gp/gpx-animator/package.nix
index 8e6ecafd5aeb..e88693221330 100644
--- a/pkgs/by-name/gp/gpx-animator/package.nix
+++ b/pkgs/by-name/gp/gpx-animator/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   gradle_8,
   jdk17,
   makeBinaryWrapper,
   nix-update-script,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gpx-animator";
   version = "1.8.2";


```
