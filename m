From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fish: fix cross-compile
Date: Thu, 13 Mar 2025 11:40:37 +0000
Message-ID: <389486.patch.9b58e094df9c@nixpkgs.nixlore.dev>
In-Reply-To: <389486@nixpkgs.nixlore.dev>
References: <389486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389486/commits/9b58e094df9cd044bff05a8affc2631e2bfd81c7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its rust cmake module is not able to accurately determine the target
architecture for the rust compiler. This results in the rust part being
built for the build platform.
---
 pkgs/by-name/fi/fish/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 3ae0a4e0e7e3..778410e8e294 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -268,6 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       "-DCMAKE_INSTALL_DOCDIR=${placeholder "doc"}/share/doc/fish"
+      "-DRust_CARGO_TARGET=${stdenv.hostPlatform.rust.rustcTarget}"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-DMAC_CODESIGN_ID=OFF"
