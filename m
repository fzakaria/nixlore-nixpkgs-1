From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distribution: 3.0.0-alpha.1 -> 3.0.0-beta.1
Date: Thu, 11 Jul 2024 09:11:07 +0000
Message-ID: <326263.patch.aacbcb197d20@nixpkgs.nixlore.dev>
In-Reply-To: <326263@nixpkgs.nixlore.dev>
References: <326263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326263/commits/aacbcb197d2047ed86208e64692e86a6c05b59cd
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/di/distribution/package.nix | 33 +++++++-----------------
 1 file changed, 9 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 9da917b51218..7f2e4c5407b7 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -1,38 +1,23 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, fetchpatch
-, nix-update-script
-, testers
-, distribution
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+  distribution,
 }:
 
 buildGoModule rec {
   pname = "distribution";
-  version = "3.0.0-alpha.1";
+  version = "3.0.0-beta.1";
 
   src = fetchFromGitHub {
     owner = "distribution";
     repo = "distribution";
     rev = "v${version}";
-    hash = "sha256-reguAtBkEC9OMUTdCtFY6l0fkk28VoA0IlPcQ0sz84I=";
+    hash = "sha256-tiTwrcRtOEIs1sCkzHXY1TPYw0TOdDvM2Y8YdgQjEmI=";
   };
 
-  patches = [
-    # fix: load gcs credentials and client inside DriverConstructor
-    # Needed to pass the tests. Remove with next update.
-    (fetchpatch {
-      url = "https://github.com/distribution/distribution/commit/14366a2dff6a8f595e39d258085381731b43cec6.diff";
-      hash = "sha256-0ns9JuIeLBzRLMVxY6uaWTIYcRRbuwQ+n9tmK+Pvf4U=";
-    })
-    # fix: add missing skip in s3 driver test
-    # Needed to pass the tests. Remove with next update.
-    (fetchpatch {
-      url = "https://github.com/distribution/distribution/commit/6908e0d5facd31ed32046df03a09040c964be0b3.patch";
-      hash = "sha256-ww+BwBGw+dkZ2FhVzynehR+sNYCgq8/KkPDP9ac6NWg=";
-    })
-  ];
-
   vendorHash = null;
 
   checkFlags = [
