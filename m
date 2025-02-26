From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cosmic-player: add updateScript
Date: Wed, 26 Feb 2025 19:49:20 +0000
Message-ID: <385360.patch.f50cace56b93@nixpkgs.nixlore.dev>
In-Reply-To: <385360@nixpkgs.nixlore.dev>
References: <385360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385360/commits/f50cace56b93f4beaae79e7d52f85286ed7c0200
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-player/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index e70f66141d77..ad93070244b0 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -12,6 +12,7 @@
   gst_all_1,
   libglvnd,
   libgbm,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -70,6 +71,15 @@ rustPlatform.buildRustPackage rec {
     libcosmicAppWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/pop-os/cosmic-player";
     description = "Media player for the COSMIC Desktop Environment";
