From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orogene: add versionCheckHook
Date: Sat, 03 May 2025 13:42:37 +0000
Message-ID: <403924.patch.81e46d3620a9@nixpkgs.nixlore.dev>
In-Reply-To: <403924@nixpkgs.nixlore.dev>
References: <403924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403924/commits/81e46d3620a9a03b48116960f9f2584be9630d72
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orogene/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/or/orogene/package.nix b/pkgs/by-name/or/orogene/package.nix
index de22a6fe300b..c19b5e3a4f3b 100644
--- a/pkgs/by-name/or/orogene/package.nix
+++ b/pkgs/by-name/or/orogene/package.nix
@@ -6,6 +6,7 @@
   openssl,
   stdenv,
   darwin,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -46,6 +47,13 @@ rustPlatform.buildRustPackage rec {
     export HOME=$(mktemp -d)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/oro";
+  versionCheckProgramArg = "--version";
+
   meta = with lib; {
     description = "Package manager for tools that use node_modules";
     homepage = "https://github.com/orogene/orogene";
