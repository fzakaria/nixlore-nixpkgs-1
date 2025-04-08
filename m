From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] cosmic-edit: add passthru.tests
Date: Tue, 08 Apr 2025 18:31:20 +0000
Message-ID: <397188.patch.815cb12dcc5d@nixpkgs.nixlore.dev>
In-Reply-To: <397188@nixpkgs.nixlore.dev>
References: <397188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397188/commits/815cb12dcc5df87e691a74496032b6498fca1eec
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-edit/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
index f9077e2c283c..d30051be8245 100644
--- a/pkgs/by-name/co/cosmic-edit/package.nix
+++ b/pkgs/by-name/co/cosmic-edit/package.nix
@@ -16,6 +16,7 @@
   wayland,
   xorg,
   vulkan-loader,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -84,6 +85,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
   '';
 
+  passthru.tests = {
+    inherit (nixosTests)
+      cosmic
+      cosmic-autologin
+      cosmic-noxwayland
+      cosmic-autologin-noxwayland
+      ;
+  };
+
   meta = with lib; {
     homepage = "https://github.com/pop-os/cosmic-edit";
     description = "Text Editor for the COSMIC Desktop Environment";
