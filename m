From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: fix versionCheckHook
Date: Sun, 22 Dec 2024 19:33:46 +0000
Message-ID: <367436.patch.5b0ca47d6476@nixpkgs.nixlore.dev>
In-Reply-To: <367436@nixpkgs.nixlore.dev>
References: <367436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367436/commits/5b0ca47d64760b76d6d5049b1e2943eae0913dcb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 48776af163de..59b3e92fd660 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -251,6 +251,7 @@ stdenv.mkDerivation (
     nativeInstallCheckInputs = [
       versionCheckHook
     ];
+    versionCheckProgram = "${placeholder "out"}/bin/nvim";
     versionCheckProgramArg = [ "--version" ];
     doInstallCheck = true;
 
