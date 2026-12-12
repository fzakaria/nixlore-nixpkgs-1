From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cjose: 0.6.2.2 -> 0.6.2.8 (#561605, #561602)
Date: Sat, 12 Dec 2026 11:25:01 +0000
Message-ID: <601263.patch.85d0303d7378@nixpkgs.nixlore.dev>
In-Reply-To: <601263@nixpkgs.nixlore.dev>
References: <601263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601263/commits/85d0303d7378e29b4bad1e9c4a171b9a17881162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5)
(cherry picked from commit 5d7bd9d739351e8957e4f3500fe438d68c7fd520)
---
 pkgs/by-name/cj/cjose/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cj/cjose/package.nix b/pkgs/by-name/cj/cjose/package.nix
index 5b6a65c5a7af..fad4007eaa9f 100644
--- a/pkgs/by-name/cj/cjose/package.nix
+++ b/pkgs/by-name/cj/cjose/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   doxygen,
@@ -13,23 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cjose";
-  version = "0.6.2.2";
+  version = "0.6.2.8";
 
   src = fetchFromGitHub {
     owner = "OpenIDC";
     repo = "cjose";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vDvCxMpgCdteGvNxy2HCNRaxbhxOuTadL0nM2wkFHtk=";
+    sha256 = "sha256-6Z1mbjoKBmt2xfr6NHqHlaksZCLAELnMMNlrqZagR/c=";
   };
 
-  patches = [
-    # avoid using empty prototypes; support Clang 15 and XCode 14.3 - https://github.com/OpenIDC/cjose/pull/19
-    (fetchpatch {
-      url = "https://github.com/OpenIDC/cjose/commit/63e90cf464d6a470e26886435e8d7d96a66747f6.patch";
-      hash = "sha256-+C5AIejb9InOGiOgUNfuP89J18O71rnq1pXyroxEDFQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -48,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/OpenIDC/cjose";
-    changelog = "https://github.com/OpenIDC/cjose/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/OpenIDC/cjose/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "C library for Javascript Object Signing and Encryption. This is a maintained fork of the original project";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ midchildan ];
