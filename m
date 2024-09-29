From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix darwin build failure by changing dependency version
Date: Sun, 29 Sep 2024 20:19:32 +0000
Message-ID: <345356.patch.378d9759cb47@nixpkgs.nixlore.dev>
In-Reply-To: <345356@nixpkgs.nixlore.dev>
References: <345356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345356/commits/378d9759cb47c74881a35cac9ef82300f15907e9
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 86d8a0dd0139..3bfd0a839957 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -93,7 +93,7 @@ let
     ];
   };
 
-  metalFrameworks = with darwin.apple_sdk_11_0.frameworks; [
+  metalFrameworks = with darwin.apple_sdk.frameworks; [
     Accelerate
     Metal
     MetalKit
