From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libblockdev: add updateScript
Date: Sat, 09 Nov 2024 08:40:21 +0000
Message-ID: <354711.patch.3a1817aaa9bb@nixpkgs.nixlore.dev>
In-Reply-To: <354711@nixpkgs.nixlore.dev>
References: <354711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354711/commits/3a1817aaa9bb4502d68a4d0494fdf0943e9c1a6d
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblockdev/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index 6e0f9858f730..7aebb5159bc3 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -28,6 +28,7 @@
 , e2fsprogs
 , libnvme
 , keyutils
+, nix-update-script
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblockdev";
@@ -89,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
       ${lib.makeBinPath [ thin-provisioning-tools ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/storaged-project/libblockdev/raw/${finalAttrs.src.rev}/NEWS.rst";
     description = "Library for manipulating block devices";
