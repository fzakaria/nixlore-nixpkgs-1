From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin/make-bootstrap-tools.nix: add libcodedirectory.1.dylib
Date: Tue, 30 Jul 2024 19:29:37 +0000
Message-ID: <331145.patch.4b35b26dad10@nixpkgs.nixlore.dev>
In-Reply-To: <331145@nixpkgs.nixlore.dev>
References: <331145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331145/commits/4b35b26dad10bc2bb57c86ff17536a6e92e1ba3c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libcodedirectory.1.dylib` is needed by ld64 and several tools from cctools such as `codesign_allocate`.
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 3d1894315ff1..95a083419286 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -112,6 +112,7 @@ rec {
       for i in as ld ar ranlib nm strip otool install_name_tool lipo codesign_allocate; do
         cp ${getBin darwin.binutils-unwrapped}/bin/$i $out/bin
       done
+      cp -d ${getLib ld64}/lib/libcodedirectory*.dylib $out/lib
 
       # Copy coreutils, bash, etc.
       cp ${getBin coreutils_}/bin/* $out/bin
