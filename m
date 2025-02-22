From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] limine: reenable zerocallusedregs hardening
Date: Sat, 22 Feb 2025 16:06:30 +0000
Message-ID: <384280.patch.21102c07a5d6@nixpkgs.nixlore.dev>
In-Reply-To: <384280@nixpkgs.nixlore.dev>
References: <384280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384280/commits/21102c07a5d6cfb3f2953b5d5c27762e11408f86
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should just work for the installer binary, doesn't matter for the freestanding part since it's built with unwrapped compiler
---
 pkgs/by-name/li/limine/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 0d50b75cb411..46752ae0b344 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -72,11 +72,6 @@ stdenv.mkDerivation {
     hash = "sha256-pwoR9ptMpdhdEe/Kbyc+smv9oNIqtJ9L0KFdf6/g0Ec=";
   };
 
-  hardeningDisable = [
-    # clang doesn't support this for RISC-V target
-    "zerocallusedregs"
-  ];
-
   enableParallelBuilding = true;
 
   nativeBuildInputs =
