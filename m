From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xsimd: add isPower to badPlatforms
Date: Sun, 07 Jan 2024 23:37:47 +0000
Message-ID: <279475.patch.b48f51e537ed@nixpkgs.nixlore.dev>
In-Reply-To: <279475@nixpkgs.nixlore.dev>
References: <279475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475/commits/b48f51e537edd7f142acfb2ddce434d4af74e641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xsimd does not support PowerPC SIMD primitives (Altivec).  Also, the
build fails badly on PowerPC.
---
 pkgs/development/libraries/xsimd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
index 3a9a90fbe2bc..2a72626bdd33 100644
--- a/pkgs/development/libraries/xsimd/default.nix
+++ b/pkgs/development/libraries/xsimd/default.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd3;
     maintainers = with maintainers; [ tobim ];
     platforms = platforms.all;
+    badPlatforms = [ lib.systems.inspect.patterns.isPower ];  # no AltiVec support, build fails
   };
 })
