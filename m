From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] darwin.libiconv: disable test timeouts
Date: Sat, 17 May 2025 14:27:49 +0000
Message-ID: <407990.patch.b8f31ffb9d98@nixpkgs.nixlore.dev>
In-Reply-To: <407990@nixpkgs.nixlore.dev>
References: <407990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407990/commits/b8f31ffb9d9870396b5390b2db004fc342cbf7cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Times out frequently on Hydra.

(cherry picked from commit 45a5d04b6d262524db6d6f541ba33ccdf14bd126)
---
 .../darwin/apple-source-releases/libiconv/package.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
index 0803ff7a4dad..52cb03245a0e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
@@ -78,7 +78,7 @@ mkAppleDerivation (finalAttrs: {
   # Can’t use `mesonCheckPhase` because it runs the wrong hooks for `installCheckPhase`.
   installCheckPhase = ''
     runHook preInstallCheck
-    meson test --no-rebuild
+    meson test --no-rebuild --print-errorlogs --timeout-multiplier=0
     runHook postInstallCheck
   '';
 
