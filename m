From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcalc: workaround for vendored <complex>
Date: Thu, 02 Jan 2025 10:28:28 +0000
Message-ID: <370176.patch.6e95ad3b2b49@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176/commits/6e95ad3b2b49d5da92feb3c310286a650c349dd6
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/sagemath/lcalc/-/issues/16

add -D_GLIBCXX_COMPLEX -D_LIBCPP_COMPLEX -D_LIBCPP___FWD_COMPLEX_H to
prevent including system <complex> and use the vendored copy.
---
 pkgs/by-name/lc/lcalc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
index f81ea501270f..22f326219a47 100644
--- a/pkgs/by-name/lc/lcalc/package.nix
+++ b/pkgs/by-name/lc/lcalc/package.nix
@@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-RxWZ7T0I9zV7jUVnL6jV/PxEoU32KY7Q1UsOL5Lonuc=";
   };
 
+  # workaround for vendored GCC 3.5 <complex>
+  # https://gitlab.com/sagemath/lcalc/-/issues/16
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-D_GLIBCXX_COMPLEX"
+    "-D_LIBCPP_COMPLEX"
+    "-D_LIBCPP___FWD_COMPLEX_H"
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gengetopt
