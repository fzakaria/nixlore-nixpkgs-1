From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpfi: fix gcc-14 build
Date: Wed, 01 Jan 2025 09:30:31 +0000
Message-ID: <369907.patch.05191604c041@nixpkgs.nixlore.dev>
In-Reply-To: <369907@nixpkgs.nixlore.dev>
References: <369907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369907/commits/05191604c0411b5f3cadffac78c7ce794e075e30
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.inria.fr/mpfi/mpfi/-/commit/a02e3f9cc10767cc4284a2ef6554f6df85e41982
---
 pkgs/by-name/mp/mpfi/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mp/mpfi/package.nix b/pkgs/by-name/mp/mpfi/package.nix
index a5ba01b2af84..4076f1840229 100644
--- a/pkgs/by-name/mp/mpfi/package.nix
+++ b/pkgs/by-name/mp/mpfi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   autoreconfHook,
   texinfo,
   mpfr,
@@ -26,6 +27,15 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "${src.name}/mpfi";
 
+  patches = [
+    (fetchpatch {
+      name = "incorrect-types-corrected.patch";
+      url = "https://gitlab.inria.fr/mpfi/mpfi/-/commit/a02e3f9cc10767cc4284a2ef6554f6df85e41982.patch";
+      relative = "mpfi";
+      hash = "sha256-ogUoZbQMkZMF8chSGdDymH/ewzjKSSc7GAMK2Wp58uo=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     texinfo
