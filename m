From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libhangul: build from source
Date: Sun, 11 May 2025 12:44:14 +0000
Message-ID: <406162.patch.24b041cfa87b@nixpkgs.nixlore.dev>
In-Reply-To: <406162@nixpkgs.nixlore.dev>
References: <406162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406162/commits/24b041cfa87b0edae65f29682cf5a197917eb8e5
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhangul/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
index b913ddadaaa4..caec4833b7df 100644
--- a/pkgs/by-name/li/libhangul/package.nix
+++ b/pkgs/by-name/li/libhangul/package.nix
@@ -1,23 +1,33 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhangul";
   version = "0.2.0";
 
-  src = fetchurl {
-    url = "https://github.com/libhangul/libhangul/releases/download/libhangul-${finalAttrs.version}/libhangul-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6gTmoM9IQKKjtWQcF2EGjHhpEDbbg50IOPTnplU6USA=";
+  src = fetchFromGitHub {
+    owner = "libhangul";
+    repo = "libhangul";
+    hash = "sha256-1cTDsRJpT5TLdJN8D2LfOISWeAOlSO6zKZOaCrTxooM=";
+    tag = "libhangul-${finalAttrs.version}";
   };
 
+  preAutoreconf = "./autogen.sh";
   configureFlags = [
     # detection doesn't work for cross builds
     "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
   meta = {
     description = "Core algorithm library for Korean input routines";
     mainProgram = "hangul";
