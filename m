From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vrcx: Simplify update process
Date: Mon, 03 Feb 2025 10:41:22 +0000
Message-ID: <379068.patch.92016f20e2b3@nixpkgs.nixlore.dev>
In-Reply-To: <379068@nixpkgs.nixlore.dev>
References: <379068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379068/commits/92016f20e2b3a3d1d38e34ab204af1a2b957ee2f
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index c850d25e382f..e7c618d6b28b 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -7,9 +7,10 @@
 let
   pname = "vrcx";
   version = "2025.01.31";
+  filename = builtins.replaceStrings [ "." ] [ "" ] version;
   src = fetchurl {
     hash = "sha256-hrAsy/yv8GW0mIDA5PJLUs4EYNufPiOplLlmb9pFwX4=";
-    url = "https://github.com/vrcx-team/VRCX/releases/download/v${version}/VRCX_20250131.AppImage";
+    url = "https://github.com/vrcx-team/VRCX/releases/download/v${version}/VRCX_${filename}.AppImage";
   };
   appimageContents = appimageTools.extract {
     inherit pname src version;
