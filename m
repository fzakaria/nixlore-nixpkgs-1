From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: fix versionCheckHook
Date: Sun, 24 Nov 2024 22:39:07 +0000
Message-ID: <358837.patch.d3ddcd3f6f21@nixpkgs.nixlore.dev>
In-Reply-To: <358837@nixpkgs.nixlore.dev>
References: <358837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358837/commits/d3ddcd3f6f211d98a21da3bbd4e97b3e6c9645f5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 027dc511fb9b..bbaa205a05a6 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   rustPlatform,
   versionCheckHook,
+  python3Packages,
   nix-update-script,
 }:
 
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage rec {
     "uv"
   ];
 
+  # Tests require python3
   doCheck = false;
 
   postInstall = ''
@@ -46,12 +48,14 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/uv --generate-shell-completion zsh)
   '';
 
-  nativeCheckInputs = [
+  nativeInstallCheckInputs = [
     versionCheckHook
   ];
   versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
 
   passthru = {
+    tests.uv-python = python3Packages.uv;
     updateScript = nix-update-script { };
   };
 
