From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.network: allow local networking on Darwin
Date: Sun, 11 May 2025 04:30:25 +0000
Message-ID: <406059.patch.f21f97368602@nixpkgs.nixlore.dev>
In-Reply-To: <406059@nixpkgs.nixlore.dev>
References: <406059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406059/commits/f21f973686020e1b22ad63d91b02893f3cbddc1a
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise `checkPhase` fails with the sandboxing enabled:
https://gist.github.com/al3xtjames/ff511f36890388345d51a410a2fc18f9
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 005afaa1ab85..22af40617fcc 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -331,6 +331,10 @@ self: super:
 
     sysinfo = dontCheck super.sysinfo;
 
+    network = super.network.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
   }
   // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
     # aarch64-darwin
