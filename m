From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] csfml: replace `prePatch` with `postPatch`
Date: Thu, 16 May 2024 09:03:06 +0000
Message-ID: <312161.patch.aac0c39ad098@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/aac0c39ad098a0106fe736c93c0995ada09b9235
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/cs/csfml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
index 4db1d78ba566..1b9b6c5b84ce 100644
--- a/pkgs/by-name/cs/csfml/package.nix
+++ b/pkgs/by-name/cs/csfml/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ sfml ];
   cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace tools/pkg-config/* \
       --replace-fail 'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' "libdir=@CMAKE_INSTALL_FULL_LIBDIR@"
   '';
