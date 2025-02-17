From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cosmic-applibrary: add updateScript
Date: Mon, 17 Feb 2025 21:04:11 +0000
Message-ID: <382935.patch.4d8ea4f13b1d@nixpkgs.nixlore.dev>
In-Reply-To: <382935@nixpkgs.nixlore.dev>
References: <382935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382935/commits/4d8ea4f13b1d9be5ee70e232f66ad55b05a258ad
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index d0286f7da7f9..e565dcd182d4 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   libcosmicAppHook,
   just,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-applibrary";
@@ -40,6 +41,15 @@ rustPlatform.buildRustPackage {
     substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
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
     homepage = "https://github.com/pop-os/cosmic-applibrary";
     description = "Application Template for the COSMIC Desktop Environment";
