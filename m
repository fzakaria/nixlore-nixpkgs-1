From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opencv4: revert Darwin SDK workaround
Date: Wed, 09 Apr 2025 15:05:27 +0000
Message-ID: <397398.patch.9e75b2565365@nixpkgs.nixlore.dev>
In-Reply-To: <397398@nixpkgs.nixlore.dev>
References: <397398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397398/commits/9e75b2565365cccc93a1b5512ed2d16d1765ac19
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary.

This partially reverts commit 12f58047cd1036b2fc4b94152de467810bd07f41.
---
 pkgs/development/libraries/opencv/4.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 0b57a0bbf336..04e49c7fdcd4 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -88,7 +88,6 @@
   enabledModules ? [ ],
 
   bzip2,
-  apple-sdk_14, # earlier SDKs cause linking issues on x86_64
   callPackage,
 }@inputs:
 
@@ -417,7 +416,6 @@ effectiveStdenv.mkDerivation {
     ]
     ++ optionals effectiveStdenv.hostPlatform.isDarwin [
       bzip2
-      apple-sdk_14
     ]
     ++ optionals enableDocs [
       doxygen
