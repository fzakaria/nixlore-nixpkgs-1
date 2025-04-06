From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] u-config: fetch source using fetchurl
Date: Sun, 06 Apr 2025 18:23:10 +0000
Message-ID: <396618.patch.a6de0d8b1e30@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/a6de0d8b1e305de83d385cfa9e57aa4a52e47159
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This permits use during bootstrap.
---
 pkgs/by-name/u-/u-config/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index cc88e1807689..8a03b7956a1c 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
@@ -27,11 +27,10 @@ stdenv.mkDerivation (
     pname = "u-config";
     version = "0.33.3";
 
-    src = fetchFromGitHub {
-      owner = "skeeto";
-      repo = "u-config";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-2chZwS8aC7mbPJwsf5tju2ZNZNda650qT+ARjNJ2k2g=";
+    # fetch using fetchurl to permit use during bootstrap
+    src = fetchurl {
+      url = "https://github.com/skeeto/u-config/releases/download/v${finalAttrs.version}/u-config-${finalAttrs.version}.tar.gz";
+      hash = "sha256-wtSGgU99/UJ06Ww5+tmorhBx70It+cvfp2EO8fCH9ew=";
     };
 
     nativeBuildInputs = [ installShellFiles ];
