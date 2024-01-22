From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgsMusl.spidermonkey_115: fix build
Date: Mon, 22 Jan 2024 14:57:52 +0000
Message-ID: <282919.patch.25a87aa122aa@nixpkgs.nixlore.dev>
In-Reply-To: <282919@nixpkgs.nixlore.dev>
References: <282919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282919/commits/25a87aa122aaad35a1da65f64e7b63a5ddf028fb
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes musl build for: spidermonkey_115, spidermonkey_102, spidermonkey_91
- Mark musl build broken for: spidermonkey_78
---
 .../development/interpreters/spidermonkey/common.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index ff9bb39e0a29..49a65b086465 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -71,8 +71,15 @@ stdenv.mkDerivation (finalAttrs: rec {
       url = "https://src.fedoraproject.org/rpms/mozjs91/raw/rawhide/f/0001-Python-Build-Use-r-instead-of-rU-file-read-modes.patch";
       hash = "sha256-WgDIBidB9XNQ/+HacK7jxWnjOF8PEUt5eB0+Aubtl48=";
     })
+  ] ++ lib.optionals (lib.versionAtLeast version "91" && stdenv.hostPlatform.isMusl) [
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/community/mozjs115/fix-rust-target.patch";
+      hash = "sha256-YneyPhsj6QyzLoyTrmaM+G1ybHO5ypz/L3rAJOCh7bI=";
+    })
   ];
 
+  env.RUST_TARGET = lib.optionalString stdenv.hostPlatform.isMusl stdenv.hostPlatform.config;
+
   nativeBuildInputs = [
     cargo
     m4
@@ -193,7 +200,10 @@ stdenv.mkDerivation (finalAttrs: rec {
     homepage = "https://spidermonkey.dev/";
     license = licenses.mpl20; # TODO: MPL/GPL/LGPL tri-license for 78.
     maintainers = with maintainers; [ abbradar lostnet catap ];
-    broken = stdenv.isDarwin && versionAtLeast version "115"; # Requires SDK 13.3 (see #242666).
+    broken = # Requires SDK 13.3 (see #242666).
+      (stdenv.isDarwin && versionAtLeast version "115")
+      # Broken for Musl for versions before 91, patch needs adaptation
+      || (stdenv.hostPlatform.isMusl && (lib.versionAtLeast "91" version) );
     platforms = platforms.unix;
   };
 })
