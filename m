From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] vcpkg-tool: add missing runtime deps
Date: Mon, 01 Jul 2024 18:24:39 +0000
Message-ID: <323866.patch.d801c41d12dc@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866/commits/d801c41d12dc8bc6b5c94f82edbe6f6f6d1d508e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 312efb3806da..0fcb045186e2 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -5,6 +5,7 @@
 , cacert
 , cmake
 , cmakerc
+, curl
 , fmt
 , git
 , gzip
@@ -12,6 +13,7 @@
 , ninja
 , openssh
 , python3
+, unzip
 , zip
 , zstd
 , extraRuntimeDeps ? []
@@ -55,12 +57,14 @@ stdenv.mkDerivation (finalAttrs: {
     runtimeDeps = [
       cacert
       cmake
+      curl
       git
       gzip
       meson
       ninja
       openssh
       python3
+      unzip
       zip
       zstd
     ] ++ extraRuntimeDeps;
