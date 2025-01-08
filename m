From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bicon: unstable-2020-06-04 -> unstable-2024-01-31
Date: Wed, 08 Jan 2025 12:02:02 +0000
Message-ID: <372110.patch.53ae00c74986@nixpkgs.nixlore.dev>
In-Reply-To: <372110@nixpkgs.nixlore.dev>
References: <372110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372110/commits/53ae00c749861cf9acd5c5b1410814610927542c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicon/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bi/bicon/package.nix b/pkgs/by-name/bi/bicon/package.nix
index d5055459e2d1..06e00f358f46 100644
--- a/pkgs/by-name/bi/bicon/package.nix
+++ b/pkgs/by-name/bi/bicon/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   perl,
@@ -13,25 +12,15 @@
 
 stdenv.mkDerivation rec {
   pname = "bicon";
-  version = "unstable-2020-06-04";
+  version = "unstable-2024-01-31";
 
   src = fetchFromGitHub {
     owner = "behdad";
     repo = pname;
-    rev = "64ae10c94b94a573735a2c2b1502334b86d3b1f7";
-    sha256 = "0ixsf65j4dbdl2aazjc2j0hiagbp6svvfwfmyivha0i1k5yx12v1";
+    rev = "48720c0f22197d4d5f7b0f5162a3d8f071e6e8a8";
+    hash = "sha256-4pvI4T+fdgCirHDc0h3vP5AZyqfnBKv5R3fJICnpmF4=";
   };
 
-  patches = [
-    # Fix build on clang-13. Pull the change pending upstream
-    # inclusion: https://github.com/behdad/bicon/pull/29
-    (fetchpatch {
-      name = "clang.patch";
-      url = "https://github.com/behdad/bicon/commit/20f5a79571f222f96e07d7c0c5e76e2c9ff1c59a.patch";
-      sha256 = "0l1dm7w52k57nv3lvz5pkbwp021mlsk3csyalxi90np1lx5sqbd1";
-    })
-  ];
-
   buildInputs = [
     fribidi
     kbd
