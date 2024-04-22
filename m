From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pkgs/top-level/make-tarball.nix: save another copy
Date: Mon, 22 Apr 2024 20:05:00 +0000
Message-ID: <306095.patch.e30966158634@nixpkgs.nixlore.dev>
In-Reply-To: <306095@nixpkgs.nixlore.dev>
References: <306095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306095/commits/e3096615863499aa8d9a415985056a8eedc27254
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/make-tarball.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index ccc1d1d519cb..0e17ebef074a 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -27,6 +27,8 @@ pkgs.releaseTools.sourceTarball {
     echo "git-revision is $(cat .git-revision)"
   '';
 
+  dontUnpack = true;
+
   dontBuild = false;
 
   doCheck = true;
@@ -47,19 +49,21 @@ pkgs.releaseTools.sourceTarball {
     fi
 
     packages=$out/packages.json.br
-    brotli -9 < packages.json > $packages
 
     mkdir -p $out/nix-support
+    brotli -9 < packages.json > $packages
     echo "file json-br $packages" >> $out/nix-support/hydra-build-products
   '';
 
   distPhase = ''
     mkdir -p $out/tarballs
     XZ_OPT="-T0" tar \
-      --transform="s/^[.]/$releaseName/" \
+      --absolute-names \
+      --transform="s|^$src|$releaseName|g" \
+      --transform="s|^$(pwd)|$releaseName|g" \
       --create \
       --xz \
       --file=$out/tarballs/$releaseName.tar.xz \
-      .
+      $src $(pwd)/{.version-suffix,.git-revision}
   '';
 }
