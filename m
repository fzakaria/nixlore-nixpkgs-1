From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.sail:_0.18_=E2=86=92_0.19?=
Date: Fri, 28 Mar 2025 10:53:04 +0000
Message-ID: <393969.patch.587db3f92bd0@nixpkgs.nixlore.dev>
In-Reply-To: <393969@nixpkgs.nixlore.dev>
References: <393969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393969/commits/587db3f92bd0c728a1a3334bb994c62d90ff0e33
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sail-riscv: 0.6 → 0.7
---
 pkgs/applications/virtualization/sail-riscv/default.nix | 8 ++------
 pkgs/development/ocaml-modules/sail/default.nix         | 4 ++--
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
index 60410f96097f..cb288daf8598 100644
--- a/pkgs/applications/virtualization/sail-riscv/default.nix
+++ b/pkgs/applications/virtualization/sail-riscv/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sail-riscv";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "riscv";
     repo = pname;
     rev = version;
-    hash = "sha256-cO0ZOr2frMMLE9NUGDxy9+KpuyBnixw6wcNzUArxDiE=";
+    hash = "sha256-Keu96+yHWUEFO3rRLvF7rzcJmF3y/V/uyK7TIFj0Xw0=";
   };
 
   nativeBuildInputs = [
@@ -35,10 +35,6 @@ stdenv.mkDerivation rec {
   ];
   strictDeps = true;
 
-  postPatch = ''
-    rm -r prover_snapshots
-  '';
-
   preBuild = ''
     ninja \
       riscv_sim_rv32d      \
diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
index 236ac44f0444..8b2c4aaf817e 100644
--- a/pkgs/development/ocaml-modules/sail/default.nix
+++ b/pkgs/development/ocaml-modules/sail/default.nix
@@ -16,7 +16,7 @@
   lem,
   linksem,
   yojson,
-  version ? "0.18",
+  version ? "0.19",
 }:
 
 buildDunePackage {
@@ -25,7 +25,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/rems-project/sail/releases/download/${version}/sail-${version}.tbz";
-    hash = "sha256-/NvaFPHtWfow4j2jSr4CVHQW48KoP77uVgbhAKXtzzU=";
+    hash = "sha256-VFjmmsCl2fUnONGUZQnFAYl/VIesy5YQsfIMMDBdI+A=";
   };
 
   minimalOCamlVersion = "4.08";
