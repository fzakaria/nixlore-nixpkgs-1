From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtfm: write preBuild onto multiple lines
Date: Sat, 01 Feb 2025 07:57:36 +0000
Message-ID: <378466.patch.e6f734247301@nixpkgs.nixlore.dev>
In-Reply-To: <378466@nixpkgs.nixlore.dev>
References: <378466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378466/commits/e6f734247301dc03507307ab1064be8a3d3c3e57
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtfm/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
index 451cfb15b423..bf5856c57ba5 100644
--- a/pkgs/by-name/rt/rtfm/package.nix
+++ b/pkgs/by-name/rt/rtfm/package.nix
@@ -65,8 +65,11 @@ crystal_1_14.buildCrystalPackage {
   '';
 
   preBuild = ''
-    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
-    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/
+    cd lib/gi-crystal
+    shards build -Dpreview_mt --release --no-debug
+    cd ../..
+    mkdir bin/
+    cp lib/gi-crystal/bin/gi-crystal bin/
   '';
 
   buildTargets = [ "all" ];
