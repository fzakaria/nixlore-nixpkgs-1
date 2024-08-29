From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hydra: 2024-08-21 -> 0-unstable-2024-08-27
Date: Thu, 29 Aug 2024 04:11:21 +0000
Message-ID: <338097.patch.13348a54090d@nixpkgs.nixlore.dev>
In-Reply-To: <338097@nixpkgs.nixlore.dev>
References: <338097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338097/commits/13348a54090de8ee0dd18185a714a689f75f022d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/9ee3c6aea2d8f96cd45429297ccdf015f8a1c209...2d79b0a4da9e2a8ff97c1173aa56fe92e1f4629b
---
 pkgs/development/tools/misc/hydra/default.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 95dd5dca6f2a..1b6bf433ce81 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -1,6 +1,5 @@
 { stdenv
 , lib
-, fetchpatch2
 , nix
 , perlPackages
 , buildEnv
@@ -124,27 +123,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
-  version = "2024-08-21";
+  version = "0-unstable-2024-08-27";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "9ee3c6aea2d8f96cd45429297ccdf015f8a1c209";
-    hash = "sha256-k0EsitHNP4Mpm0wEZ+3n4WXo5TN64wH0DNTfFTf6YpI=";
+    rev = "2d79b0a4da9e2a8ff97c1173aa56fe92e1f4629b";
+    hash = "sha256-ZU8/LzdZ0nbUxVxTsRZyMpTGEtps9oG0Yx2cpS9J8I4=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/NixOS/hydra/commit/916531dc9ccee52e6dab256232933fcf6d198158.patch";
-      hash = "sha256-JOtlYr+K934UIqHvfLMd/jfRRU+Tci0kvtyhOvlwxEs=";
-    })
-    (fetchpatch2 {
-      name = "CVE-2024-45049.patch";
-      url = "https://github.com/NixOS/hydra/commit/f73043378907c2c7e44f633ad764c8bdd1c947d5.patch";
-      hash = "sha256-IS6GCuRLW+ULDD7udpGX2tO85bV2gGOX6DLLw3NTkJU=";
-    })
-  ];
-
   buildInputs = [
     unzip
     libpqxx
