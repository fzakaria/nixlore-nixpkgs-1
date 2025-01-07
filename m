From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lo: fix build with liblo 0.32
Date: Tue, 07 Jan 2025 02:40:34 +0000
Message-ID: <371656.patch.c1a6549febc3@nixpkgs.nixlore.dev>
In-Reply-To: <371656@nixpkgs.nixlore.dev>
References: <371656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371656/commits/c1a6549febc3c3052931e167e56cd5aaf0d43ab7
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lo/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
index 083de69b36cc..dd2dc8d49328 100644
--- a/pkgs/development/ocaml-modules/lo/default.nix
+++ b/pkgs/development/ocaml-modules/lo/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   buildDunePackage,
   fetchFromGitHub,
   dune-configurator,
@@ -19,6 +20,13 @@ buildDunePackage rec {
     sha256 = "0mi8h6f6syxjkxz493l5c3l270pvxx33pz0k3v5465wqjsnppar2";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/savonet/ocaml-lo/commit/0b43bdf113c7e2c27d55c6a5f81f2fa4b30b5454.patch";
+      hash = "sha256-Y5xewkKgTX9WIpbmVA9uA6N7KOPPhNguTWvowgoAcNU=";
+    })
+  ];
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ liblo ];
 
