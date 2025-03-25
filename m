From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lttv: fix build with gcc14
Date: Tue, 25 Mar 2025 20:17:39 +0000
Message-ID: <393190.patch.16d8b5578b2b@nixpkgs.nixlore.dev>
In-Reply-To: <393190@nixpkgs.nixlore.dev>
References: <393190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393190/commits/16d8b5578b2b2929b1c4bba774a4cc639b97c7e8
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from upstream fixing compilation error:
```
state.c: In function 'check_expand':
state.c:274:14: error: type of 'nb' defaults to 'int' []
  274 | static guint check_expand(nb, id)
      |              ^~~~~~~~~~~~
```
---
 pkgs/by-name/lt/lttv/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/lt/lttv/package.nix b/pkgs/by-name/lt/lttv/package.nix
index f6f0223d270c..e7719dc3bd92 100644
--- a/pkgs/by-name/lt/lttv/package.nix
+++ b/pkgs/by-name/lt/lttv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   glib,
   gtk2,
@@ -18,6 +19,15 @@ stdenv.mkDerivation rec {
     sha256 = "1faldxnh9dld5k0vxckwpqw241ya1r2zv286l6rpgqr500zqw7r1";
   };
 
+  patches = [
+    # fix build with gcc14:
+    (fetchpatch {
+      name = "lttv-c99-compatibility-fix.patch";
+      url = "https://git.lttng.org/?p=lttv.git;a=patch;h=6b9d59fe4cc1dc943501ab6ede93856b2f06c3ce";
+      hash = "sha256-zcLHBri0i10NGkgiZT6QRZbixffYvkzLaFBeC/ESF/U=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     glib
