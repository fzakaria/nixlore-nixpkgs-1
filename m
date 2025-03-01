From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] xdg-desktop-portal-cosmic: fix service execution
Date: Sat, 01 Mar 2025 20:18:24 +0000
Message-ID: <386198.patch.18f5ab940abe@nixpkgs.nixlore.dev>
In-Reply-To: <386198@nixpkgs.nixlore.dev>
References: <386198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386198/commits/18f5ab940abe09baf095383b17091b7cf7061f93
X-GitHub-Login: HeitorAugustoLN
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
