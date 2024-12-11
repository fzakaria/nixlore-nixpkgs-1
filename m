From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wstunnel: fix darwin build
Date: Wed, 11 Dec 2024 20:08:30 +0000
Message-ID: <364341.patch.ccf8574922c5@nixpkgs.nixlore.dev>
In-Reply-To: <364341@nixpkgs.nixlore.dev>
References: <364341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364341/commits/ccf8574922c52f4e03eb5ecb3b432dae19524114
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 4a9df17f8eaf..aff7ecc6ab17 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -2,9 +2,11 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  stdenv,
   nixosTests,
   nix-update-script,
   versionCheckHook,
+  apple-sdk_11,
 }:
 
 let
@@ -27,6 +29,10 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ versionCheckHook ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_11
+  ];
+
   doInstallCheck = true;
 
   checkFlags = [
