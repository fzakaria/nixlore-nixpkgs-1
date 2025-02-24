From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: remove XDG_RUNTIME_DIR in check phase
Date: Mon, 24 Feb 2025 00:15:25 +0000
Message-ID: <384634.patch.5177d2e4b080@nixpkgs.nixlore.dev>
In-Reply-To: <384634@nixpkgs.nixlore.dev>
References: <384634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384634/commits/5177d2e4b0805ab48c03dfa0c625cf444208ebdb
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer necessary:
https://github.com/YaLTeR/niri/commit/0226d9aec2fabc215c1bff8f7d37260370b5ad07
---
 pkgs/by-name/ni/niri/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index ed5c9143c906..1d8215cf324e 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -103,10 +103,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     );
   };
 
-  preCheck = ''
-    export XDG_RUNTIME_DIR=$(mktemp -d)
-  '';
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
