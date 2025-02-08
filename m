From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-node-client: add versionCheckHook and updateScript
Date: Sat, 08 Feb 2025 00:47:14 +0000
Message-ID: <380243.patch.2bafb0e95a6f@nixpkgs.nixlore.dev>
In-Reply-To: <380243@nixpkgs.nixlore.dev>
References: <380243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380243/commits/2bafb0e95a6f5b71deaa059feb5a9d5505605dcc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-node-client/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
index 5fe372124b4c..4c000ed895ab 100644
--- a/pkgs/by-name/ne/neovim-node-client/package.nix
+++ b/pkgs/by-name/ne/neovim-node-client/package.nix
@@ -3,6 +3,8 @@
   buildNpmPackage,
   fetchNpmDeps,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -32,12 +34,23 @@ buildNpmPackage rec {
     ln -s $out/lib/node_modules/neovim/node_modules/.bin/neovim-node-host $out/bin/neovim-node-host
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/neovim-node-host";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
-    mainProgram = "neovim-node-host";
     description = "Nvim msgpack API client and remote plugin provider";
     homepage = "https://github.com/neovim/node-client";
     changelog = "https://github.com/neovim/node-client/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fidgetingbits ];
+    mainProgram = "neovim-node-host";
   };
 }
