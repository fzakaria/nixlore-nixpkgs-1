From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] identity: use versionCheckHook
Date: Thu, 07 Nov 2024 20:58:17 +0000
Message-ID: <354325.patch.6952de9ce100@nixpkgs.nixlore.dev>
In-Reply-To: <354325@nixpkgs.nixlore.dev>
References: <354325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354325/commits/6952de9ce100bc4231b6d610b76ff409e8b60df8
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index bcfa4d3178ca..1dc05c1c4ca1 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -20,6 +20,7 @@
   pkg-config,
   rustPlatform,
   rustc,
+  versionCheckHook,
   wrapGAppsHook4,
 }:
 
@@ -77,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   cargoCheckType = if (finalAttrs.mesonBuildType != "debug") then "release" else "debug";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   checkPhase = ''
     runHook preCheck
 
