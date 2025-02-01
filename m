From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] xdg-desktop-portal-cosmic: fix service execution
Date: Sat, 01 Feb 2025 08:21:54 +0000
Message-ID: <378470.patch.2678e4a7cb3e@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/2678e4a7cb3e952ae55952a9f67afbb200910fae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service file was configured to use /bin/false which has two issues:
1. /bin
2. The service intentionally fails to start
---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 11758dbac7e7..763f2af42921 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -9,6 +9,7 @@
   libgbm,
   pipewire,
   gst_all_1,
+  coreutils,
   nix-update-script,
 }:
 
@@ -47,6 +48,12 @@ rustPlatform.buildRustPackage rec {
 
   checkInputs = [ gst_all_1.gstreamer ];
 
+  # Also modifies the functionality by replacing 'false' with 'true' to enable the portal to start properly.
+  postPatch = ''
+    substituteInPlace data/org.freedesktop.impl.portal.desktop.cosmic.service \
+      --replace-fail 'Exec=/bin/false' 'Exec=${lib.getExe' coreutils "true"}'
+  '';
+
   dontCargoInstall = true;
 
   makeFlags = [
