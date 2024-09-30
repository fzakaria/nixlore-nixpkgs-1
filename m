From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: prefer badPlatforms over broken for macos
Date: Mon, 30 Sep 2024 07:00:47 +0000
Message-ID: <345440.patch.d5aa65e8663b@nixpkgs.nixlore.dev>
In-Reply-To: <345440@nixpkgs.nixlore.dev>
References: <345440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345440/commits/d5aa65e8663b4a7061bfeccb15a2e6270431770f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works better with `availableOn`
---
 pkgs/by-name/de/deno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 3635f4027763..687d837952a2 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -113,6 +113,6 @@ rustPlatform.buildRustPackage rec {
     ];
     # NOTE: `aligned_alloc` error on darwin SDK < 10.15. Can't do usual overrideSDK with rust toolchain in current implementation.
     # Should be fixed with darwin SDK refactor and can be revisited.
-    broken = stdenv.isDarwin && stdenv.isx86_64;
+    badPlatforms = [ "x86_64-darwin" ];
   };
 }
