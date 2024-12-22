From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: fix versionCheckHook by specifing executable
Date: Sun, 22 Dec 2024 19:32:59 +0000
Message-ID: <367435.patch.409dd4c58e56@nixpkgs.nixlore.dev>
In-Reply-To: <367435@nixpkgs.nixlore.dev>
References: <367435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367435/commits/409dd4c58e56ac43639a3187940b3ec24bddcb8c
X-GitHub-Login: PerchunPak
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
 
