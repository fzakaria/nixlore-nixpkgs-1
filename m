From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] psc-package: remove references to deprecated `darwin.Libsystem` stub
Date: Mon, 21 Apr 2025 00:05:08 +0000
Message-ID: <400424.patch.606076e6c18e@nixpkgs.nixlore.dev>
In-Reply-To: <400424@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424/commits/606076e6c18e4032f65585473b1551a6fe8ba3bc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psc-package/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ps/psc-package/package.nix b/pkgs/by-name/ps/psc-package/package.nix
index dcdceee7cd93..0b69b4db9bd0 100644
--- a/pkgs/by-name/ps/psc-package/package.nix
+++ b/pkgs/by-name/ps/psc-package/package.nix
@@ -6,7 +6,6 @@
   gmp,
   zlib,
   libiconv,
-  darwin,
   installShellFiles,
 }:
 
@@ -52,7 +51,6 @@ stdenv.mkDerivation rec {
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool \
-        -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib \
         -change /usr/lib/libiconv.2.dylib ${libiconv}/libiconv.2.dylib \
         $PSC_PACKAGE
     ''
