From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] virt-viewer: add testVersion
Date: Tue, 23 Apr 2024 15:12:56 +0000
Message-ID: <306307.patch.f4bee4186d2b@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/f4bee4186d2b21fd46f426cf7a5e899db5f9a5d1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-viewer/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
index b0bf423605f3..5215cd4162d0 100644
--- a/pkgs/applications/virtualization/virt-viewer/default.nix
+++ b/pkgs/applications/virtualization/virt-viewer/default.nix
@@ -31,11 +31,12 @@
 , spiceSupport ? true
 , vte
 , wrapGAppsHook3
+, testers
 }:
 
 with lib;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "virt-viewer";
   version = "11.0";
 
@@ -99,6 +100,10 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux/post_install.py
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "A viewer for remote virtual machines";
     maintainers = with maintainers; [ raskin atemu ];
@@ -110,4 +115,4 @@ stdenv.mkDerivation rec {
       downloadPage = "https://virt-manager.org/download.html";
     };
   };
-}
+})
