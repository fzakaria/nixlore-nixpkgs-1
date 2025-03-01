From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kew: updateScript, install and version checks
Date: Sat, 01 Mar 2025 22:59:31 +0000
Message-ID: <386250.patch.af05d750e053@nixpkgs.nixlore.dev>
In-Reply-To: <386250@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250/commits/af05d750e0530823b4e5ee4a892bb8b5b82104c6
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index ba564720e230..d04a301055bf 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -11,6 +11,8 @@
 , faad2
 , libogg
 , pkg-config
+, versionCheckHook
+, gitUpdater
 }:
 
 stdenv.mkDerivation(finalAttrs: {
@@ -32,6 +34,15 @@ stdenv.mkDerivation(finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
   meta = {
     description = "Command-line music player for Linux";
     homepage = "https://github.com/ravachol/kew";
