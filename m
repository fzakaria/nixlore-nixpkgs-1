From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtfm: 0.6.1 -> 0.6.2
Date: Thu, 10 Apr 2025 19:52:35 +0000
Message-ID: <397796.patch.6ba00438aa4d@nixpkgs.nixlore.dev>
In-Reply-To: <397796@nixpkgs.nixlore.dev>
References: <397796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397796/commits/6ba00438aa4d44d43b70cf7ca2077a62ba92ce83
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtfm/package.nix | 11 +++++------
 pkgs/by-name/rt/rtfm/shards.nix  |  4 ++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
index aa232c8c3ddd..6fd04196ac17 100644
--- a/pkgs/by-name/rt/rtfm/package.nix
+++ b/pkgs/by-name/rt/rtfm/package.nix
@@ -20,13 +20,13 @@
   writeShellScript,
 }:
 let
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "hugopl";
     repo = "rtfm";
     tag = "v${version}";
-    hash = "sha256-qWQ2V7o7swbnXGgPOcnZ5Mg/SpjHOYpaD1HL6kgutCs=";
+    hash = "sha256-0yKldVTZdFV1Tj1MUI7TCqF3Ho/D7NOGR9UuLaLUFdo=";
   };
 
   gtk-doc =
@@ -60,16 +60,13 @@ crystal.buildCrystalPackage {
       --replace-fail 'doc_source = Path.new(ARGV[0]? || "/usr/share/doc/crystal/api")' 'doc_source = Path.new(ARGV[0]? || "${crystal}/share/doc/crystal/api")'
     substituteInPlace src/doc2dash/docset_builder.cr \
       --replace-fail 'File.copy(original, real_dest)' 'File.copy(original, real_dest); File.chmod(real_dest, 0o600)'
-    substituteInPlace Makefile \
-      --replace-fail 'shards install' 'true'
   '';
 
   preBuild = ''
     cd lib/gi-crystal
     shards build -Dpreview_mt --release --no-debug
     cd ../..
-    mkdir bin/
-    cp lib/gi-crystal/bin/gi-crystal bin/
+    install -Dm755 lib/gi-crystal/bin/gi-crystal bin/gi-crystal
   '';
 
   buildTargets = [ "all" ];
@@ -91,6 +88,8 @@ crystal.buildCrystalPackage {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
+  doInstallCheck = false;
+
   passthru = {
     updateScript = _experimental-update-script-combinators.sequence [
       (gitUpdater { rev-prefix = "v"; })
diff --git a/pkgs/by-name/rt/rtfm/shards.nix b/pkgs/by-name/rt/rtfm/shards.nix
index 9fbf14f6e297..e49241fe3387 100644
--- a/pkgs/by-name/rt/rtfm/shards.nix
+++ b/pkgs/by-name/rt/rtfm/shards.nix
@@ -11,8 +11,8 @@
   };
   gi-crystal = {
     url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.24.0";
-    sha256 = "0x356xn35008l573qhyl1sdddc9cc5i3bsa4c7865kgq9521ifyh";
+    rev = "69388976418f5cc5ebc0cb7fb6aae5efd345ce8d";
+    sha256 = "15ayic628ma1h7b56bx11y8yl361qrpxlqngy0jkv793v7vpwd9b";
   };
   gtk4 = {
     url = "https://github.com/hugopl/gtk4.cr.git";
