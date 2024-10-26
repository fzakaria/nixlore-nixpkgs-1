From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwa-mem2: fix build on x86_64-darwin
Date: Sat, 26 Oct 2024 06:49:40 +0000
Message-ID: <351356.patch.afaf2aab0448@nixpkgs.nixlore.dev>
In-Reply-To: <351356@nixpkgs.nixlore.dev>
References: <351356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351356/commits/afaf2aab0448c90516f5bac06ff527f5d1242d3c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bwa-mem2/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
index 0a2d2c8d2052..eb6b01b147f9 100644
--- a/pkgs/applications/science/biology/bwa-mem2/default.nix
+++ b/pkgs/applications/science/biology/bwa-mem2/default.nix
@@ -34,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     else if stdenv.hostPlatform.avx512Support then "arch=avx512"
     else "arch=sse41")
   ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=register"
+      "-Wno-error=implicit-function-declaration"
+    ];
+  };
+
   enableParallelBuilding = true;
   installPhase = ''
     runHook preInstall
