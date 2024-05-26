From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yara: 4.5.0 -> 4.5.1
Date: Sun, 26 May 2024 05:18:58 +0000
Message-ID: <314760.patch.71adf1f7324a@nixpkgs.nixlore.dev>
In-Reply-To: <314760@nixpkgs.nixlore.dev>
References: <314760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314760/commits/71adf1f7324a256968f3db2e566a17ca57299b46
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/yara/compare/refs/tags/v4.5.0...v4.5.1

Changelog: https://github.com/VirusTotal/yara/releases/tag/v4.5.1
---
 pkgs/tools/security/yara/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
index 44b1544ab935..efb3d022baf3 100644
--- a/pkgs/tools/security/yara/default.nix
+++ b/pkgs/tools/security/yara/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pcre,
   pkg-config,
@@ -21,23 +20,15 @@
 
 stdenv.mkDerivation rec {
   pname = "yara";
-  version = "4.5.0";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AecHsUBtBleUkWuYMQ4Tx/PY8cs9j7JwqncBziJD0hA=";
+    hash = "sha256-JIpRsCUz6ibzL9TC0FyGydgpZy40yDxUvaCWTAeSDq0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "LFS64.patch";
-      url = "https://github.com/VirusTotal/yara/commit/833a580430abe0fbc9bc17a21fb95bf36dacf367.patch";
-      hash = "sha256-EmwyDsxaNd9zfpAOu6ZB9kzg04qB7LAD7UJB3eAuKd8=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
