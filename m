From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] envision: autopatchelf after build
Date: Mon, 16 Dec 2024 15:58:41 +0000
Message-ID: <365640.patch.4f63c7c033e4@nixpkgs.nixlore.dev>
In-Reply-To: <365640@nixpkgs.nixlore.dev>
References: <365640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365640/commits/4f63c7c033e4e41680a446aa3e1045280c2d133d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb45ad8681f07c57ebff47a7b827cb9927f6d028)
---
 pkgs/by-name/en/envision/autopatchelf.patch | 205 ++++++++++++++++++++
 pkgs/by-name/en/envision/package.nix        | 108 +++++++----
 2 files changed, 278 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/en/envision/autopatchelf.patch

diff --git a/pkgs/by-name/en/envision/autopatchelf.patch b/pkgs/by-name/en/envision/autopatchelf.patch
new file mode 100644
index 000000000000..d1999e70cea6
--- /dev/null
+++ b/pkgs/by-name/en/envision/autopatchelf.patch
@@ -0,0 +1,205 @@
+diff --git a/src/builders/build_basalt.rs b/src/builders/build_basalt.rs
+index e67e081..9ae1966 100644
+--- a/src/builders/build_basalt.rs
++++ b/src/builders/build_basalt.rs
+@@ -6,6 +6,7 @@ use crate::{
+     util::file_utils::rm_rf,
+ };
+ use std::collections::{HashMap, VecDeque};
++use std::env;
+ 
+ pub fn get_build_basalt_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -101,6 +102,21 @@ pub fn get_build_basalt_jobs(profile: &Profile, clean_build: bool) -> VecDeque<W
+                 .to_string(),
+         ]),
+     ));
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--ignore-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
+diff --git a/src/builders/build_libsurvive.rs b/src/builders/build_libsurvive.rs
+index b4b0dc3..69871d4 100644
+--- a/src/builders/build_libsurvive.rs
++++ b/src/builders/build_libsurvive.rs
+@@ -9,6 +9,7 @@ use std::{
+     collections::{HashMap, VecDeque},
+     path::Path,
+ };
++use std::env;
+ 
+ pub fn get_build_libsurvive_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -71,6 +72,21 @@ pub fn get_build_libsurvive_jobs(profile: &Profile, clean_build: bool) -> VecDeq
+     }
+     jobs.push_back(cmake.get_build_job());
+     jobs.push_back(cmake.get_install_job());
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--ignore-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
+diff --git a/src/builders/build_monado.rs b/src/builders/build_monado.rs
+index f379d6f..5710add 100644
+--- a/src/builders/build_monado.rs
++++ b/src/builders/build_monado.rs
+@@ -9,6 +9,7 @@ use std::{
+     collections::{HashMap, VecDeque},
+     path::Path,
+ };
++use std::env;
+ 
+ pub fn get_build_monado_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -83,6 +84,21 @@ pub fn get_build_monado_jobs(profile: &Profile, clean_build: bool) -> VecDeque<W
+     }
+     jobs.push_back(cmake.get_build_job());
+     jobs.push_back(cmake.get_install_job());
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--ignore-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
+diff --git a/src/builders/build_opencomposite.rs b/src/builders/build_opencomposite.rs
+index 631b69f..72e8a73 100644
+--- a/src/builders/build_opencomposite.rs
++++ b/src/builders/build_opencomposite.rs
+@@ -9,6 +9,7 @@ use std::{
+     collections::{HashMap, VecDeque},
+     path::Path,
+ };
++use std::env;
+ 
+ pub fn get_build_opencomposite_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -48,6 +49,21 @@ pub fn get_build_opencomposite_jobs(profile: &Profile, clean_build: bool) -> Vec
+         jobs.push_back(cmake.get_prepare_job());
+     }
+     jobs.push_back(cmake.get_build_job());
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--ignore-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
+diff --git a/src/builders/build_openhmd.rs b/src/builders/build_openhmd.rs
+index 1157eca..534a895 100644
+--- a/src/builders/build_openhmd.rs
++++ b/src/builders/build_openhmd.rs
+@@ -3,6 +3,7 @@ use crate::{
+     util::file_utils::rm_rf,
+ };
+ use std::{collections::VecDeque, path::Path};
++use std::env;
+ 
+ pub fn get_build_openhmd_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -80,6 +81,22 @@ pub fn get_build_openhmd_jobs(profile: &Profile, clean_build: bool) -> VecDeque<
+             "install".into(),
+         ]),
+     ));
++    // autopatchelf job
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--ignore-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
+diff --git a/src/builders/build_wivrn.rs b/src/builders/build_wivrn.rs
+index f2a415d..a160186 100644
+--- a/src/builders/build_wivrn.rs
++++ b/src/builders/build_wivrn.rs
+@@ -9,6 +9,7 @@ use std::{
+     collections::{HashMap, VecDeque},
+     path::Path,
+ };
++use std::env;
+ 
+ pub fn get_build_wivrn_jobs(profile: &Profile, clean_build: bool) -> VecDeque<WorkerJob> {
+     let mut jobs = VecDeque::<WorkerJob>::new();
+@@ -60,6 +61,21 @@ pub fn get_build_wivrn_jobs(profile: &Profile, clean_build: bool) -> VecDeque<Wo
+     }
+     jobs.push_back(cmake.get_build_job());
+     jobs.push_back(cmake.get_install_job());
++    jobs.push_back(WorkerJob::new_cmd(
++        None,
++        "auto-patchelf".into(),
++        Some(
++            [
++                vec![
++                    "--no-add-existing",
++                    "--paths".into(),
++                    build_dir.into_os_string().into_string().unwrap(),
++                    "--libs".into(),
++                ],
++                env::var("libs").unwrap_or_default().split(":").map(|s| s.to_string()).collect(),
++            ].concat()
++        ),
++    ));
+ 
+     jobs
+ }
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 665206d44740..cdcaf01400da 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -1,45 +1,36 @@
 {
+  lib,
+  pkgs,
   buildFHSEnv,
   envision-unwrapped,
 }:
 
-buildFHSEnv {
-  name = "envision";
-
-  extraOutputsToInstall = [ "dev" ];
-
-  strictDeps = true;
-
-  # TODO: I'm pretty suspicious of this list of additonal required dependencies. Are they all really needed?
-  targetPkgs =
-    pkgs:
-    [ pkgs.envision-unwrapped ]
-    ++ (with pkgs; [
-      stdenv.cc.libc
-      gcc
-    ])
-    ++ (
-      # OpenHMD dependencies
-      pkgs.openhmd.buildInputs ++ pkgs.openhmd.nativeBuildInputs
-    )
-    ++ (
-      # OpenComposite dependencies
-      pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs
-    )
-    ++ (
-      # Monado dependencies
+let
+  runtimeBuildDeps =
+    pkgs':
+    with pkgs';
+    (
       (
-        pkgs.monado.buildInputs
-        ++ pkgs.monado.nativeBuildInputs
-        ++ (with pkgs; [
+        # OpenHMD dependencies
+        openhmd.buildInputs ++ openhmd.nativeBuildInputs
+      )
+      ++ (
+        # OpenComposite dependencies
+        opencomposite.buildInputs ++ opencomposite.nativeBuildInputs ++ [ boost ]
+      )
+      ++ (
+        # Monado dependencies
+        monado.buildInputs
+        ++ monado.nativeBuildInputs
+        ++ [
           # Additional dependencies required by Monado when built using Envision
-          mesa
-          shaderc
+          mesa # TODO: Does this really need "mesa-common-dev"?
           xorg.libX11
           xorg.libxcb
           xorg.libXrandr
           xorg.libXrender
           xorg.xorgproto
+
           # Additional dependencies required for Monado WMR support
           bc
           fmt
@@ -51,7 +42,17 @@ buildFHSEnv {
           lz4.dev
           tbb
           libxkbcommon
-        ])
+
+          # Not required for build, but autopatchelf requires them
+          glibc
+          SDL2
+          bluez
+          librealsense
+          onnxruntime
+          libusb1
+          libjpeg
+          libGL
+        ]
       )
     )
     ++ (
@@ -63,13 +64,47 @@ buildFHSEnv {
       ++ pkgs.wivrn.nativeBuildInputs
       ++ (with pkgs; [
         glib
+        avahi
+        cmake
+        cli11
+        ffmpeg
+        git
+        gst_all_1.gstreamer
+        gst_all_1.gst-plugins-base
         libmd
         ninja
-      ])
-      ++ (with pkgs; [
-        android-tools # For adb installing WiVRn APKs
+        nlohmann_json
+        openxr-loader
+        pipewire
+        systemdLibs # udev
+        vulkan-loader
+        vulkan-headers
+        x264
       ])
     );
+in
+buildFHSEnv rec {
+  name = "envision";
+  inherit (envision-unwrapped) version;
+
+  extraOutputsToInstall = [
+    "dev"
+    "lib"
+  ];
+
+  strictDeps = true;
+
+  targetPkgs =
+    pkgs':
+    [
+      (pkgs'.envision-unwrapped.overrideAttrs (oldAttrs: {
+        patches = (oldAttrs.patches or [ ]) ++ [ ./autopatchelf.patch ]; # Adds an envision build step to run autopatchelf
+      }))
+      pkgs'.auto-patchelf
+      pkgs'.gcc
+      pkgs'.android-tools # For adb installing WiVRn APKs
+    ]
+    ++ (runtimeBuildDeps pkgs');
 
   profile = ''
     export CMAKE_LIBRARY_PATH=/usr/lib
@@ -81,7 +116,10 @@ buildFHSEnv {
     ln -s ${envision-unwrapped}/share $out/share
   '';
 
-  runScript = "envision";
+  # Putting libgcc.lib in runtimeBuildDeps causes error "ld: cannot find crt1.o: No such file or directory"
+  runScript = "env libs=${
+    lib.makeLibraryPath ((runtimeBuildDeps pkgs) ++ [ pkgs.libgcc.lib ])
+  } envision --skip-dependency-check";
 
   meta = envision-unwrapped.meta // {
     description = "${envision-unwrapped.meta.description} (with build environment)";
