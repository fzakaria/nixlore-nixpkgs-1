From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] volk_2: unpin python311
Date: Fri, 30 May 2025 00:10:16 +0000
Message-ID: <412204.patch.5a1f82be1bdc@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204/commits/5a1f82be1bdccac0dc109170f541a281a5160612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volk_2/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vo/volk_2/package.nix b/pkgs/by-name/vo/volk_2/package.nix
index 57b849fcc28b..fa32bf920a60 100644
--- a/pkgs/by-name/vo/volk_2/package.nix
+++ b/pkgs/by-name/vo/volk_2/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  python311,
+  python3,
   enableModTool ? true,
   removeReferencesTo,
   fetchpatch,
@@ -49,10 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    # This version of the project wasn't updated to use Python 3.12 which
-    # doesn't include the deprecated distutils module.
-    python311
-    python311.pkgs.mako
+    python3
+    python3.pkgs.mako
+    python3.pkgs.distutils
     removeReferencesTo
   ];
 
