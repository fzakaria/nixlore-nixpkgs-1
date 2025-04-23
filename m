From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libiconv: disable test timeouts
Date: Wed, 23 Apr 2025 17:28:46 +0000
Message-ID: <401183.patch.45a5d04b6d26@nixpkgs.nixlore.dev>
In-Reply-To: <401183@nixpkgs.nixlore.dev>
References: <401183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401183/commits/45a5d04b6d262524db6d6f541ba33ccdf14bd126
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Times out frequently on Hydra.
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
 
