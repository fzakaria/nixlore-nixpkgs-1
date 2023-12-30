From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] yourkit-java: change the references to profiler.sh
Date: Sat, 30 Dec 2023 23:21:27 +0000
Message-ID: <277811.patch.b8ae983352a6@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/b8ae983352a67e50949886a600bfb8f66ee54b9f
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index 3d872d5e50b9..5448937a0393 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out
     cp -pr bin lib license.html license-redist.txt probes samples $out
+    for i in attach integrate; do
+        sed -i -e 's|profiler.sh|yourkit-java-profiler|' $out/bin/$i.sh
+    done
     for i in attach integrate profiler; do
         mv $out/bin/$i.sh $out/bin/yourkit-java-$i
     done
