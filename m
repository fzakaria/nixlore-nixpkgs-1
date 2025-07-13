From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergiraf: do not install "mgf_dev"
Date: Sun, 13 Jul 2025 11:26:06 +0000
Message-ID: <424807.patch.ee4541be4945@nixpkgs.nixlore.dev>
In-Reply-To: <424807@nixpkgs.nixlore.dev>
References: <424807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424807/commits/ee4541be494587ed6fcb4e051a4cb11118eb36cb
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's the same size as the main binary
---
 pkgs/by-name/me/mergiraf/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index a1abc3ab407d..b41bb53baee4 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -31,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   versionCheckProgramArg = "--version";
 
+  cargoBuildFlags = [
+    # don't install the `mgf_dev`
+    "--bin"
+    "mergiraf"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
