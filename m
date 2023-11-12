From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.9 -> 4.9.1
Date: Sun, 12 Nov 2023 10:52:52 +0000
Message-ID: <267029.patch.3db67f85ca42@nixpkgs.nixlore.dev>
In-Reply-To: <267029@nixpkgs.nixlore.dev>
References: <267029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267029/commits/3db67f85ca4232e6e42350b11be03c079d07d1db
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quickemu-project/quickemu/compare/4.9...4.9.1
---
 pkgs/development/quickemu/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index 39400d5b4bc6..a8286ef5df9d 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -25,7 +25,6 @@
 , quickemu
 , testers
 , installShellFiles
-, fetchpatch
 }:
 let
   runtimePaths = [
@@ -51,23 +50,15 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "4.9";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
     rev = version;
-    hash = "sha256-ZCHGZb4mdtnNfFBcSqZJRW7fmkTBrWrVko3iwEhO1RY=";
+    hash = "sha256-tWl16dd0a6pDz+cUZx9Ku2ov+LJZabR2cDso5tPbML4=";
   };
 
-  patches = [
-    # https://github.com/quickemu-project/quickemu/pull/815
-    (fetchpatch {
-      url = "https://github.com/quickemu-project/quickemu/commit/2b9d95a746fd85be0cea48e5544b18dc3ae18d27.patch";
-      hash = "sha256-fTJEd3o7LznT1mGwfxXWlW8XM1BmIeId+j8pGjIfIcE=";
-    })
-  ];
-
   postPatch = ''
     sed -i \
       -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${OVMFFull.fd}/FV/OVMF_CODE.fd","${OVMFFull.fd}/FV/OVMF_VARS.fd" |' \
