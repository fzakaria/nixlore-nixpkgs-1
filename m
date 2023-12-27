From: "Derek Kulinski" <d@kulinski.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: enable sigstop in editline to allow suspending repl with Ctrl+Z
Date: Wed, 27 Dec 2023 23:03:24 +0000
Message-ID: <277195.patch.73626b0ee1f0@nixpkgs.nixlore.dev>
In-Reply-To: <277195@nixpkgs.nixlore.dev>
References: <277195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277195/commits/73626b0ee1f07b340c668a5a0ba6ac22f4e77db6
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 9259c7e21f1a..4164f7f55ea1 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -68,6 +68,10 @@ in
   # passthru tests
 , pkgsi686Linux
 }: let
+editline_sigstop = editline.overrideAttrs (old: {
+  # enable SIGSTOP (needed to allow the use of Ctrl+Z in REPL)
+  configureFlags = old.configureFlags or [] ++ [ "--enable-sigstop" ];
+});
 self = stdenv.mkDerivation {
   pname = "nix";
 
@@ -104,7 +108,7 @@ self = stdenv.mkDerivation {
     brotli
     bzip2
     curl
-    editline
+    editline_sigstop
     libsodium
     openssl
     sqlite
