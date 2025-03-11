From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acgtk: fix build with fmt 0.10.0
Date: Tue, 11 Mar 2025 02:33:02 +0000
Message-ID: <388870.patch.545829c5d1fb@nixpkgs.nixlore.dev>
In-Reply-To: <388870@nixpkgs.nixlore.dev>
References: <388870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388870/commits/545829c5d1fb3d87e211b9686efa5c86a13a0892
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acgtk/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
index 420f53ef35d6..599e2f522002 100644
--- a/pkgs/by-name/ac/acgtk/package.nix
+++ b/pkgs/by-name/ac/acgtk/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   ocamlPackages,
 }:
 
@@ -18,6 +19,14 @@ stdenv.mkDerivation {
     hash = "sha256-XuPcubt1lvnQio+km6MhmDu41NXNVXKKpzGd/Y1XzLo=";
   };
 
+  # Compatibility with fmt 0.10.0
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.inria.fr/ACG/dev/ACGtk/-/commit/613454b376d10974f539ab398a269be061c5bc9c.patch";
+      hash = "sha256-l/V8oEgntnFtrhpTQSk7PkpaX+dBq4izG/tloCQRbDY=";
+    })
+  ];
+
   # Compatibility with logs 0.8.0
   postPatch = ''
     substituteInPlace src/utils/dune \
