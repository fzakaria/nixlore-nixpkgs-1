From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] taler-wallet-core: patch sqlite-helper script shebangs
Date: Thu, 05 Jun 2025 23:14:15 +0000
Message-ID: <414371.patch.1a8a78c71e20@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/1a8a78c71e203dc3efb8fc742fc6cec6669a577e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dd75bd295434483652d7b72971e6c32b201b0fd)
---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 43f7cf4d89c5..e136588b3726 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -95,6 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  postFixup = ''
+    # else it fails to find the python interpreter
+    patchShebangs --build $out/bin/taler-helper-sqlite3
+  '';
+
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
 
   meta = {
