From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nmh: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:36 +0000
Message-ID: <601311.patch.fedea2c543ca@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/fedea2c543caa84a885f2635237d8cee6a0a5481
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index 9ab44d38ce02..68437436ebe5 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  bashNonInteractive,
   bison,
   cyrus_sasl,
   db,
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
       ln -sf ${stdenv}/bin/true test/cleanup
     '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoreconfHook
     flex
@@ -49,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of mhmail, sendfiles, spost and other scripts
     cyrus_sasl
     db
     gdbm
