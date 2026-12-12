From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbeans: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:22:46 +0000
Message-ID: <601260.patch.ccfc1285ba9d@nixpkgs.nixlore.dev>
In-Reply-To: <601260@nixpkgs.nixlore.dev>
References: <601260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601260/commits/ccfc1285ba9daecf0e4854779c4b2be4a371130b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbeans/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index 2335d03cd820..dd87fa28232b 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -72,12 +72,13 @@ stdenv.mkDerivation {
     ln -s ${desktopItem}/share/applications/* $out/share/applications
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     unzip
-  ];
-  buildInputs = [
-    perl
+    perl # Shebangs of the ant scripts, patched from PATH
     libicns
     imagemagick
   ];
