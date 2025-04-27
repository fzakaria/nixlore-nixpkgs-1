From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: apply moraxyc's patch for security problem
Date: Sun, 27 Apr 2025 13:36:14 +0000
Message-ID: <402290.patch.9bc0408470c4@nixpkgs.nixlore.dev>
In-Reply-To: <402290@nixpkgs.nixlore.dev>
References: <402290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402290/commits/9bc0408470c4295c9f3d4abc048fe1f31b4a705b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clash-verge-rev/0001-valid-bin-path.patch | 56 +++++++++++++++++++
 pkgs/by-name/cl/clash-verge-rev/package.nix   |  5 +-
 pkgs/by-name/cl/clash-verge-rev/service.nix   |  9 +++
 3 files changed, 66 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cl/clash-verge-rev/0001-valid-bin-path.patch

diff --git a/pkgs/by-name/cl/clash-verge-rev/0001-valid-bin-path.patch b/pkgs/by-name/cl/clash-verge-rev/0001-valid-bin-path.patch
new file mode 100644
index 000000000000..573e2a61e05b
--- /dev/null
+++ b/pkgs/by-name/cl/clash-verge-rev/0001-valid-bin-path.patch
@@ -0,0 +1,56 @@
+diff --git a/src/service/core.rs b/src/service/core.rs
+index 84407a5..51081ed 100644
+--- a/src/service/core.rs
++++ b/src/service/core.rs
+@@ -7,6 +7,7 @@ use once_cell::sync::Lazy;
+ use std::{
+     collections::HashMap,
+     sync::{atomic::Ordering, Arc, Mutex},
++    env,
+ };
+ 
+ impl CoreManager {
+@@ -227,7 +228,7 @@ impl CoreManager {
+             .unwrap()
+             .running_pid
+             .load(Ordering::Relaxed) as u32;
+-        
++
+         match process::find_processes("verge-mihomo") {
+             Ok(pids) => {
+                 // 直接在迭代过程中过滤和终止
+@@ -248,18 +249,32 @@ impl CoreManager {
+                     })
+                     .filter(|&success| success)
+                     .count();
+-                    
++
+                 println!("Successfully stopped {} verge-mihomo processes", kill_count);
+             }
+             Err(e) => {
+                 eprintln!("Error finding verge-mihomo processes: {}", e);
+             }
+         }
+-        
++
+         Ok(())
+     }
+ 
+     pub fn start_clash(&self, body: StartBody) -> Result<(), String> {
++        {
++            let bin_path = std::path::Path::new(body.bin_path.as_str());
++            let current_exe = std::env::current_exe()
++                .map_err(|e| format!("Failed to get current exe path: {}", e))?;
++            let current_dir = current_exe.parent()
++                .ok_or("Failed to get current directory")?;
++
++            if !bin_path.starts_with(current_dir) {
++                return Err(format!(
++                    "Invalid binary path for clash kernel. It must be under: {}",
++                    current_dir.display()
++                ));
++            }
++        }
+         {
+             // Check clash & stop if needed
+             let is_running_clash = self
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index fd5eec1ac7cd..7a4ea2533304 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -80,9 +80,6 @@ let
       bot-wxt1221
     ];
     platforms = lib.platforms.linux;
-    knownVulnerabilities = [
-      "https://github.com/clash-verge-rev/clash-verge-rev/issues/3428"
-    ];
   };
 in
 stdenv.mkDerivation {
@@ -118,7 +115,7 @@ stdenv.mkDerivation {
     cp -r ${unwrapped}/share/* $out/share
     cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
     # This can't be symbol linked. It will find mihomo in its runtime path
-    ln -s ${service}/bin/clash-verge-service $out/bin/clash-verge-service
+    cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
     ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
     # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
     ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
index 9641abcc922d..0d23a19bbbe0 100644
--- a/pkgs/by-name/cl/clash-verge-rev/service.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/service.nix
@@ -15,6 +15,15 @@ rustPlatform.buildRustPackage {
   src = src-service;
   sourceRoot = "${src-service.name}";
 
+  patches = [
+    # Only fix for nix by moraxyc
+    # FIXME: remove until upstream fix it
+    # https://github.com/clash-verge-rev/clash-verge-rev/issues/3428
+    # Patch: Restrict bin_path in spawn_process to be under the clash-verge-service directory.
+    # This prevents arbitrary code execution by ensuring only trusted binaries from the Nix store are allowed to run.
+    ./0001-valid-bin-path.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
