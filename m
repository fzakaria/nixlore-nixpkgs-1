From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neocmakelsp: support aarch64-darwin
Date: Tue, 21 May 2024 14:08:48 +0000
Message-ID: <313409.patch.d42eb3c619b3@nixpkgs.nixlore.dev>
In-Reply-To: <313409@nixpkgs.nixlore.dev>
References: <313409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313409/commits/d42eb3c619b36343dd1139735c8305148c1ba64c
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update platforms and make sure it builds on darwin/nixos
---
 pkgs/development/tools/language-servers/neocmakelsp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/neocmakelsp/default.nix b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
index 28eeb2c17bcf..d872ed91ab3f 100644
--- a/pkgs/development/tools/language-servers/neocmakelsp/default.nix
+++ b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
     description = "Cmake lsp based on tower-lsp and treesitter";
     homepage = "https://github.com/Decodetalkers/neocmakelsp";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ [ "x86_64-darwin" "aarch64-darwin" ];
     maintainers = with maintainers; [ rewine ];
     mainProgram = "neocmakelsp";
   };
