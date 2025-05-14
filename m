From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Wed, 14 May 2025 18:35:15 +0000
Message-ID: <407100.patch.662836310db2@nixpkgs.nixlore.dev>
In-Reply-To: <407100@nixpkgs.nixlore.dev>
References: <407100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407100/commits/662836310db26cf70e2c4d09b86f6c1ddd007f8c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/photoprism/photoprism/releases/tag/250425-21ddba459
https://github.com/photoprism/photoprism/releases/tag/250426-27ec7a128
---
 pkgs/by-name/ph/photoprism/backend.nix       |  25 +++--
 pkgs/by-name/ph/photoprism/frontend.nix      |   2 +-
 pkgs/by-name/ph/photoprism/libtensorflow.nix | 104 -------------------
 pkgs/by-name/ph/photoprism/package.nix       |   8 +-
 4 files changed, 22 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/ph/photoprism/libtensorflow.nix

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index b3ea28f0b780..0946372fd42a 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -2,14 +2,26 @@
   lib,
   buildGoModule,
   coreutils,
-  libtensorflow,
+  python3,
   src,
   version,
   pkg-config,
   vips,
+  symlinkJoin,
 }:
 
-buildGoModule rec {
+let
+  # we need to copy these, to add the symlinks, so the linker actually finds these libraries
+  libtensorflow = symlinkJoin {
+    name = "libtensorflow";
+    paths = [ "${python3.pkgs.tensorflow-bin}/${python3.sitePackages}/tensorflow" ];
+    postBuild = ''
+      ln -s "$out/libtensorflow_cc.so.2" "$out/libtensorflow.so"
+      ln -s "$out/libtensorflow_framework.so.2" "$out/libtensorflow_framework.so"
+    '';
+  };
+in
+buildGoModule {
   inherit src version;
   pname = "photoprism-backend";
 
@@ -30,18 +42,17 @@ buildGoModule rec {
   ];
 
   postPatch = ''
-    substituteInPlace internal/commands/passwd.go --replace '/bin/stty' "${coreutils}/bin/stty"
+    substituteInPlace internal/commands/passwd.go --replace-fail '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-eHdnTpcVBSvGR9ZiK6A32jfjik8VClDTkv92bD8EIgA=";
+  vendorHash = "sha256-8uy0uLhGOyedqi3AvMsEdDQnFvGgeeZcL4tFgI6bzU8=";
 
   subPackages = [ "cmd/photoprism" ];
 
   # https://github.com/mattn/go-sqlite3/issues/822
-  CGO_CFLAGS = "-Wno-return-local-addr";
+  CGO_CFLAGS = "-Wno-return-local-addr -I${libtensorflow}/include";
 
-  # https://github.com/tensorflow/tensorflow/issues/43847
-  CGO_LDFLAGS = "-fuse-ld=gold";
+  CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
 
   meta = with lib; {
     homepage = "https://photoprism.app";
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index 5cb90ae8ef68..8ac445889867 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -13,7 +13,7 @@ buildNpmPackage {
     cd frontend
   '';
 
-  npmDepsHash = "sha256-3cytU/QaPSsGu/984AEh3YsdV4H5cjf/br3NSc5Zd1M=";
+  npmDepsHash = "sha256-rfZ6VE3JRR8MrB61DqueXWNoOjDE+GJnyrNujGyc8wc=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ph/photoprism/libtensorflow.nix b/pkgs/by-name/ph/photoprism/libtensorflow.nix
deleted file mode 100644
index f8dcf84d0617..000000000000
--- a/pkgs/by-name/ph/photoprism/libtensorflow.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ...
-}:
-let
-  inherit (stdenv.hostPlatform) system;
-in
-stdenv.mkDerivation rec {
-  pname = "libtensorflow-photoprism";
-  version = "1.15.2";
-
-  srcs = [
-    # Photoprism-packaged libtensorflow tarball (with pre-built libs for both arm64 and amd64)
-    # We need this specific version because of https://github.com/photoprism/photoprism/issues/222
-    (fetchurl {
-      sha256 =
-        {
-          x86_64-linux = "sha256-bZAC3PJxqcjuGM4RcNtzYtkg3FD3SrO5beDsPoKenzc=";
-          aarch64-linux = "sha256-qnj4vhSWgrk8SIjzIH1/4waMxMsxMUvqdYZPaSaUJRk=";
-        }
-        .${system};
-
-      url =
-        let
-          systemName =
-            {
-              x86_64-linux = "amd64";
-              aarch64-linux = "arm64";
-            }
-            .${system};
-        in
-        "https://dl.photoprism.app/tensorflow/${systemName}/libtensorflow-${systemName}-${version}.tar.gz";
-    })
-    # Upstream tensorflow tarball (with .h's photoprism's tarball is missing)
-    (fetchurl {
-      url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-linux-x86_64-1.15.0.tar.gz";
-      sha256 = "sha256-3sv9WnCeztNSP1XM+iOTN6h+GrPgAO/aNhfbeeEDTe0=";
-    })
-  ];
-
-  sourceRoot = ".";
-
-  unpackPhase = ''
-    sources=($srcs)
-
-    mkdir downstream upstream
-    tar xf ''${sources[0]} --directory downstream
-    tar xf ''${sources[1]} --directory upstream
-
-    mv downstream/lib .
-    mv upstream/{include,LICENSE,THIRD_PARTY_TF_C_LICENSES} .
-    rm -r downstream upstream
-
-    cd lib
-    ln -sT libtensorflow.so{,.1}
-    ln -sT libtensorflow_framework.so{,.1}
-    cd ..
-  '';
-
-  # Patch library to use our libc, libstdc++ and others
-  patchPhase =
-    let
-      rpath = lib.makeLibraryPath [
-        stdenv.cc.libc
-        stdenv.cc.cc
-      ];
-    in
-    ''
-      chmod -R +w lib
-      patchelf --set-rpath "${rpath}:$out/lib" lib/libtensorflow.so
-      patchelf --set-rpath "${rpath}" lib/libtensorflow_framework.so
-    '';
-
-  buildPhase = ''
-    # Write pkg-config file.
-    mkdir lib/pkgconfig
-    cat > lib/pkgconfig/tensorflow.pc << EOF
-    Name: TensorFlow
-    Version: ${version}
-    Description: Library for computation using data flow graphs for scalable machine learning
-    Requires:
-    Libs: -L$out/lib -ltensorflow
-    Cflags: -I$out/include/tensorflow
-    EOF
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    cp -r LICENSE THIRD_PARTY_TF_C_LICENSES lib include $out
-  '';
-
-  meta = with lib; {
-    homepage = "https://dl.photoprism.app/tensorflow/";
-    description = "Libtensorflow version for usage with photoprism backend";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benesim ];
-  };
-}
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index aed6eba24ad2..6d91f69bb35e 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -17,18 +17,17 @@
 }:
 
 let
-  version = "250321-57590c48b";
+  version = "250426-27ec7a128";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = "photoprism";
     repo = "photoprism";
     rev = version;
-    hash = "sha256-tJA1Q8kcX4UYDCV+rmHyd5gfEU8WkoaqNfx1/0Iy3l8=";
+    hash = "sha256-wsSWCTFfKQ+8aE8GKvXpA49LbBLMTE1lsJMYFLvquBM=";
   };
 
-  libtensorflow = callPackage ./libtensorflow.nix { };
-  backend = callPackage ./backend.nix { inherit libtensorflow src version; };
+  backend = callPackage ./backend.nix { inherit src version; };
   frontend = callPackage ./frontend.nix { inherit src version; };
 
   fetchModel =
@@ -99,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     homepage = "https://photoprism.app";
     description = "Personal Photo Management powered by Go and Google TensorFlow";
-    inherit (libtensorflow.meta) platforms;
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ benesim ];
     mainProgram = "photoprism";
