From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: mark cross as broken
Date: Sat, 29 Mar 2025 11:38:37 +0000
Message-ID: <394291.patch.fbeabe3c0871@nixpkgs.nixlore.dev>
In-Reply-To: <394291@nixpkgs.nixlore.dev>
References: <394291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394291/commits/fbeabe3c0871a97199e79d70d49e2bca74e3c73f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 5c72a6dbbc7f..dfb60eebab52 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -285,5 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    # checking size of Fortran CHARACTER... configure: error: Can not determine size of CHARACTER when cross-compiling
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 })
