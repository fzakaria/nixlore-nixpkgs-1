From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openslide: expose build system compiler to meson to fix cross build
Date: Tue, 19 Nov 2024 17:28:51 +0000
Message-ID: <357339.patch.8c9f891dba7e@nixpkgs.nixlore.dev>
In-Reply-To: <357339@nixpkgs.nixlore.dev>
References: <357339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357339/commits/8c9f891dba7e5d941db3a7ab252aba0c56021066
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openslide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openslide/package.nix b/pkgs/by-name/op/openslide/package.nix
index 799896f50f8f..4410526f6980 100644
--- a/pkgs/by-name/op/openslide/package.nix
+++ b/pkgs/by-name/op/openslide/package.nix
@@ -1,4 +1,5 @@
 {
+  buildPackages,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9LvQ7FG/0E0WpFyIUyrL4Fvn60iYWejjbgdKHMVOFdI=";
   };
 
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
