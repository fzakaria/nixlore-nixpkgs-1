From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysdig: nixfmt
Date: Wed, 12 Mar 2025 05:34:27 +0000
Message-ID: <389153.patch.621de936413d@nixpkgs.nixlore.dev>
In-Reply-To: <389153@nixpkgs.nixlore.dev>
References: <389153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389153/commits/621de936413d8a0b440426e59797a6ca7e255eeb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysdig/default.nix | 95 ++++++++++++-----------
 1 file changed, 50 insertions(+), 45 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index 322530fefba1..d1a420d22422 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -76,28 +76,31 @@ stdenv.mkDerivation {
     installShellFiles
     pkg-config
   ];
-  buildInputs = [
-    luajit
-    ncurses
-    openssl
-    curl
-    jq
-    tbb
-    re2
-    protobuf
-    grpc
-    yaml-cpp
-    jsoncpp
-    nlohmann_json
-    zstd
-    uthash
-  ] ++ lib.optionals stdenv.isLinux [
-    bpftools
-    elfutils
-    libbpf
-    clang
-    gcc
-  ] ++ lib.optionals (kernel != null) kernel.moduleBuildDependencies;
+  buildInputs =
+    [
+      luajit
+      ncurses
+      openssl
+      curl
+      jq
+      tbb
+      re2
+      protobuf
+      grpc
+      yaml-cpp
+      jsoncpp
+      nlohmann_json
+      zstd
+      uthash
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      bpftools
+      elfutils
+      libbpf
+      clang
+      gcc
+    ]
+    ++ lib.optionals (kernel != null) kernel.moduleBuildDependencies;
 
   hardeningDisable = [
     "pic"
@@ -158,29 +161,31 @@ stdenv.mkDerivation {
       export KERNELDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     '';
 
-  postInstall = lib.optionalString stdenv.isLinux ''
-    # Fix the bash completion location
-    installShellCompletion --bash $out/etc/bash_completion.d/sysdig
-    rm $out/etc/bash_completion.d/sysdig
-    rmdir $out/etc/bash_completion.d
-    rmdir $out/etc
-  '' + lib.optionalString (kernel != null) ''
-    make install_driver
-    kernel_dev=${kernel.dev}
-    kernel_dev=''${kernel_dev#${builtins.storeDir}/}
-    kernel_dev=''${kernel_dev%%-linux*dev*}
-    if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
-        sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
-    else
-        for i in $out/lib/modules/${kernel.modDirVersion}/{extra,updates}/scap.ko.xz; do
-          if test -f "$i"; then
-            xz -d $i
-            sed -i "s#$kernel_dev#................................#g" ''${i%.xz}
-            xz -9 ''${i%.xz}
-          fi
-        done
-    fi
-  '';
+  postInstall =
+    lib.optionalString stdenv.isLinux ''
+      # Fix the bash completion location
+      installShellCompletion --bash $out/etc/bash_completion.d/sysdig
+      rm $out/etc/bash_completion.d/sysdig
+      rmdir $out/etc/bash_completion.d
+      rmdir $out/etc
+    ''
+    + lib.optionalString (kernel != null) ''
+      make install_driver
+      kernel_dev=${kernel.dev}
+      kernel_dev=''${kernel_dev#${builtins.storeDir}/}
+      kernel_dev=''${kernel_dev%%-linux*dev*}
+      if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
+          sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
+      else
+          for i in $out/lib/modules/${kernel.modDirVersion}/{extra,updates}/scap.ko.xz; do
+            if test -f "$i"; then
+              xz -d $i
+              sed -i "s#$kernel_dev#................................#g" ''${i%.xz}
+              xz -9 ''${i%.xz}
+            fi
+          done
+      fi
+    '';
 
   meta = {
     description = "A tracepoint-based system tracing tool for Linux (with clients for other OSes)";
