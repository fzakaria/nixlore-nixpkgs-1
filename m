From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtfm: 0.6.0 -> 0.6.1
Date: Mon, 10 Mar 2025 13:58:24 +0000
Message-ID: <388691.patch.f432327ae637@nixpkgs.nixlore.dev>
In-Reply-To: <388691@nixpkgs.nixlore.dev>
References: <388691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388691/commits/f432327ae6376e74276e18363a85263a5c9fb5f5
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtfm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
index bf5856c57ba5..aa232c8c3ddd 100644
--- a/pkgs/by-name/rt/rtfm/package.nix
+++ b/pkgs/by-name/rt/rtfm/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  crystal_1_14,
+  crystal,
   wrapGAppsHook4,
   gobject-introspection,
   desktopToDarwinBundle,
@@ -20,13 +20,13 @@
   writeShellScript,
 }:
 let
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "hugopl";
     repo = "rtfm";
     tag = "v${version}";
-    hash = "sha256-KuxGQs7TPn2Lmgk/NjfoRsBtkTY0GC/DOUlQZXCdRXE=";
+    hash = "sha256-qWQ2V7o7swbnXGgPOcnZ5Mg/SpjHOYpaD1HL6kgutCs=";
   };
 
   gtk-doc =
@@ -45,7 +45,7 @@ let
       ];
     };
 in
-crystal_1_14.buildCrystalPackage {
+crystal.buildCrystalPackage {
   pname = "rtfm";
   inherit version src;
 
@@ -57,7 +57,7 @@ crystal_1_14.buildCrystalPackage {
       --replace-fail 'basedir = Path.new("/usr/share/doc")' 'basedir = Path.new(ARGV[0]? || "${gtk-doc}/share/doc")' \
       --replace-fail 'webkit2gtk-4.0' 'webkitgtk-6.0'
     substituteInPlace src/doc2dash/create_crystal_docset.cr \
-      --replace-fail 'doc_source = Path.new(ARGV[0]? || "/usr/share/doc/crystal/api")' 'doc_source = Path.new(ARGV[0]? || "${crystal_1_14}/share/doc/crystal/api")'
+      --replace-fail 'doc_source = Path.new(ARGV[0]? || "/usr/share/doc/crystal/api")' 'doc_source = Path.new(ARGV[0]? || "${crystal}/share/doc/crystal/api")'
     substituteInPlace src/doc2dash/docset_builder.cr \
       --replace-fail 'File.copy(original, real_dest)' 'File.copy(original, real_dest); File.chmod(real_dest, 0o600)'
     substituteInPlace Makefile \
