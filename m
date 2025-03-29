From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboot: fix compilation on GCC 14
Date: Sat, 29 Mar 2025 17:10:12 +0000
Message-ID: <394375.patch.61f4f97d4fc6@nixpkgs.nixlore.dev>
In-Reply-To: <394375@nixpkgs.nixlore.dev>
References: <394375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394375/commits/61f4f97d4fc66d5b6c18bc32c487465a5f76d722
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netboot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/netboot/package.nix b/pkgs/by-name/ne/netboot/package.nix
index 2041f5507472..07b020907e06 100644
--- a/pkgs/by-name/ne/netboot/package.nix
+++ b/pkgs/by-name/ne/netboot/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  # mgllex.l:398:53: error: passing argument 1 of 'copy_string' from incompatible pointer type []
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   # Disable parallel build, errors:
   #  link: `parseopt.lo' is not a valid libtool object
   enableParallelBuilding = false;
