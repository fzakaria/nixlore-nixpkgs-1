From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tint2: fix build by allowing incompatible-pointer-types
Date: Sun, 29 Dec 2024 12:14:27 +0000
Message-ID: <369100.patch.a8e169957391@nixpkgs.nixlore.dev>
In-Reply-To: <369100@nixpkgs.nixlore.dev>
References: <369100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369100/commits/a8e169957391763778dd6fe24b8d1ea095d58067
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tint2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 8d13d220a730..9c7dfb437855 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Fix build with gcc14
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=incompatible-pointer-types";
+
   nativeBuildInputs = [
     pkg-config
     cmake
