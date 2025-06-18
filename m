From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zed-editor: deal with the cant write .checksum issue
Date: Wed, 18 Jun 2025 14:31:09 +0000
Message-ID: <417872.patch.a1d455fa6613@nixpkgs.nixlore.dev>
In-Reply-To: <417872@nixpkgs.nixlore.dev>
References: <417872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417872/commits/a1d455fa66137de9e93dae49dc8eea2a99a6ad68
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ze/zed-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 9af2a7018ace..8150702e4385 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -332,6 +332,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         withGles = zed-editor.override { withGLES = true; };
       };
   };
+  env.CARGO_INCREMENTAL = 0;
 
   meta = {
     description = "High-performance, multiplayer code editor from the creators of Atom and Tree-sitter";
