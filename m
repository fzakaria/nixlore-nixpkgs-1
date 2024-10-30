From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scx: few nitpicks
Date: Wed, 30 Oct 2024 09:09:38 +0000
Message-ID: <352327.patch.b013ad162db2@nixpkgs.nixlore.dev>
In-Reply-To: <352327@nixpkgs.nixlore.dev>
References: <352327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352327/commits/b013ad162db2e0f9353c11d6c64c37ee50fc107c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7edadebf83a3fe8724579d5e903ba9b3c418821)
---
 pkgs/os-specific/linux/scx/default.nix              |  5 ++++-
 pkgs/os-specific/linux/scx/scx_bpfland/default.nix  |  2 +-
 pkgs/os-specific/linux/scx/scx_csheds.nix           | 11 +++++++----
 pkgs/os-specific/linux/scx/scx_lavd/default.nix     |  2 +-
 pkgs/os-specific/linux/scx/scx_layered/default.nix  |  2 +-
 pkgs/os-specific/linux/scx/scx_rlfifo/default.nix   |  7 ++++---
 pkgs/os-specific/linux/scx/scx_rustland/default.nix |  2 +-
 pkgs/os-specific/linux/scx/update.sh                | 13 ++++++-------
 8 files changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index 766d4ab4c61c..6a9f711562a8 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -10,6 +10,9 @@
 }:
 let
   versionInfo = lib.importJSON ./version.json;
+
+  # Useful function for packaging schedulers, should be used unless the build system is too complex
+  # passes some default values like src, version (all of which can be overridden)
   mkScxScheduler =
     packageType:
     args@{ schedulerName, ... }:
@@ -43,7 +46,7 @@ let
             "zerocallusedregs"
           ] ++ (args.hardeningDisable or [ ]);
 
-          meta = args.meta // {
+          meta = (args.meta or { }) // {
             description = args.meta.description or "";
             longDescription =
               (args.meta.longDescription or "")
diff --git a/pkgs/os-specific/linux/scx/scx_bpfland/default.nix b/pkgs/os-specific/linux/scx/scx_bpfland/default.nix
index 2a5a86f7a31e..96284e55bc40 100644
--- a/pkgs/os-specific/linux/scx/scx_bpfland/default.nix
+++ b/pkgs/os-specific/linux/scx/scx_bpfland/default.nix
@@ -4,7 +4,7 @@
   mkScxScheduler,
 }:
 
-mkScxScheduler "rust" rec {
+mkScxScheduler "rust" {
   schedulerName = "scx_bpfland";
 
   cargoRoot = "scheds/rust/scx_bpfland";
diff --git a/pkgs/os-specific/linux/scx/scx_csheds.nix b/pkgs/os-specific/linux/scx/scx_csheds.nix
index 5d5826b8202f..82d175141357 100644
--- a/pkgs/os-specific/linux/scx/scx_csheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_csheds.nix
@@ -53,7 +53,7 @@ let
   });
 
 in
-mkScxScheduler "c" rec {
+mkScxScheduler "c" {
   schedulerName = "scx_csheds";
 
   postPatch = ''
@@ -78,8 +78,11 @@ mkScxScheduler "c" rec {
 
   mesonFlags = [
     (lib.mapAttrsToList lib.mesonEnable {
+      # systemd unit is implemented in the nixos module
+      # upstream systemd files are a hassle to patch
       "systemd" = false;
       "openrc" = false;
+      # libbpf is already fetched as FOD
       "libbpf_a" = false;
       # not for nix
       "libalpm" = false;
@@ -87,7 +90,7 @@ mkScxScheduler "c" rec {
     (lib.mapAttrsToList lib.mesonBool {
       # needed libs are already fetched as FOD
       "offline" = true;
-      # rust schedulers are built seperately
+      # rust based schedulers are built seperately
       "enable_rust" = false;
     })
   ];
@@ -99,8 +102,8 @@ mkScxScheduler "c" rec {
   meta = {
     description = "Sched-ext C userspace schedulers";
     longDescription = ''
-      This includes C based schedulers such as scx_central,
-      scx_flatcg, scx_pair, scx_qmap, scx_simple, scx_userland.
+      This includes C based schedulers such as scx_central, scx_flatcg,
+      scx_nest, scx_pair, scx_qmap, scx_simple, scx_userland.
     '';
   };
 }
diff --git a/pkgs/os-specific/linux/scx/scx_lavd/default.nix b/pkgs/os-specific/linux/scx/scx_lavd/default.nix
index 21fcc2a79a16..68b278dff195 100644
--- a/pkgs/os-specific/linux/scx/scx_lavd/default.nix
+++ b/pkgs/os-specific/linux/scx/scx_lavd/default.nix
@@ -4,7 +4,7 @@
   mkScxScheduler,
 }:
 
-mkScxScheduler "rust" rec {
+mkScxScheduler "rust" {
   schedulerName = "scx_lavd";
 
   cargoRoot = "scheds/rust/scx_lavd";
diff --git a/pkgs/os-specific/linux/scx/scx_layered/default.nix b/pkgs/os-specific/linux/scx/scx_layered/default.nix
index 9f47b6462ca8..2c0f6ee14d7e 100644
--- a/pkgs/os-specific/linux/scx/scx_layered/default.nix
+++ b/pkgs/os-specific/linux/scx/scx_layered/default.nix
@@ -4,7 +4,7 @@
   mkScxScheduler,
 }:
 
-mkScxScheduler "rust" rec {
+mkScxScheduler "rust" {
   schedulerName = "scx_layered";
 
   cargoRoot = "scheds/rust/scx_layered";
diff --git a/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix b/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix
index c5b737f011db..fb5a549fddc5 100644
--- a/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix
+++ b/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix
@@ -4,7 +4,7 @@
   mkScxScheduler,
 }:
 
-mkScxScheduler "rust" rec {
+mkScxScheduler "rust" {
   schedulerName = "scx_rlfifo";
 
   cargoRoot = "scheds/rust/scx_rlfifo";
@@ -28,8 +28,9 @@ mkScxScheduler "rust" rec {
   meta = {
     description = "Sched-ext Rust userspace scheduler";
     longDescription = ''
-      scx_rlfifo is a simple FIFO scheduler runs in user-space, based on
-      the scx_rustland_core framework. Not a production ready scheduler.
+      scx_rlfifo is a simple FIFO scheduler runs in user-space, based on the
+      scx_rustland_core framework. Not for production use, but useful to test as a
+      baseline against complex scheduling polices or for a basic FIFO scheduling approach.
     '';
     mainProgram = "scx_rlfifo";
   };
diff --git a/pkgs/os-specific/linux/scx/scx_rustland/default.nix b/pkgs/os-specific/linux/scx/scx_rustland/default.nix
index 801d270f6fd8..066690e210c2 100644
--- a/pkgs/os-specific/linux/scx/scx_rustland/default.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustland/default.nix
@@ -4,7 +4,7 @@
   mkScxScheduler,
 }:
 
-mkScxScheduler "rust" rec {
+mkScxScheduler "rust" {
   schedulerName = "scx_rustland";
 
   cargoRoot = "scheds/rust/scx_rustland";
diff --git a/pkgs/os-specific/linux/scx/update.sh b/pkgs/os-specific/linux/scx/update.sh
index b48849257abe..aed9c6d66b4d 100755
--- a/pkgs/os-specific/linux/scx/update.sh
+++ b/pkgs/os-specific/linux/scx/update.sh
@@ -4,10 +4,10 @@
 
 set -euo pipefail
 
-srcJson="$(realpath "./pkgs/os-specific/linux/scx/version.json")"
-srcFolder="$(dirname "$srcJson")"
+versionJson="$(realpath "./pkgs/os-specific/linux/scx/version.json")"
+nixFolder="$(dirname "$versionJson")"
 
-localVer=$(jq -r .version <$srcJson)
+localVer=$(jq -r .version <$versionJson)
 latestVer=$(curl -s https://api.github.com/repos/sched-ext/scx/releases/latest | jq -r .tag_name | sed 's/v//g')
 
 if [ "$localVer" == "$latestVer" ]; then
@@ -36,16 +36,15 @@ jq \
   ".scx.version = \$latestVer | .scx.hash = \$latestHash |\
   .bpftool.rev = \$bpftoolRev | .bpftool.hash = \$bpftoolHash |\
   .libbpf.rev = \$libbpfRev | .libbpf.hash = \$libbpfHash" \
-  "$srcJson" | sponge $srcJson
+  "$versionJson" | sponge $versionJson
 
 rm -f Cargo.toml Cargo.lock
 
-pushd scheds/rust
 for scheduler in bpfland lavd layered rlfifo rustland; do
-  pushd "scx_$scheduler"
+  pushd "scheds/rust/scx_$scheduler"
 
   cargo generate-lockfile
-  cp Cargo.lock "$srcFolder/scx_$scheduler/Cargo.lock"
+  cp Cargo.lock "$nixFolder/scx_$scheduler/Cargo.lock"
 
   popd
 done
