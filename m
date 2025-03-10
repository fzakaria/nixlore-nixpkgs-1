From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.full: 1.0.9 -> 1.0.10
Date: Mon, 10 Mar 2025 05:08:38 +0000
Message-ID: <388603.patch.d9004b80d2bc@nixpkgs.nixlore.dev>
In-Reply-To: <388603@nixpkgs.nixlore.dev>
References: <388603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388603/commits/d9004b80d2bc290de7c0291a9c6ce066d9e25bf7
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add upstream patches to fix issue with scx_lavd (https://github.com/sched-ext/scx/issues/1482)

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 less                                          |  0
 pkgs/os-specific/linux/scx/default.nix        | 10 ++++++++++
 pkgs/os-specific/linux/scx/scx_cscheds.nix    |  2 +-
 pkgs/os-specific/linux/scx/scx_rustscheds.nix |  2 +-
 pkgs/os-specific/linux/scx/version.json       |  6 +++---
 5 files changed, 15 insertions(+), 5 deletions(-)
 create mode 100644 less

diff --git a/less b/less
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index 6e645f2f210e..112c6a9edc89 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -2,6 +2,7 @@
   lib,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
 }:
 let
   scx-common = rec {
@@ -16,6 +17,15 @@ let
       inherit (versionInfo.scx) hash;
     };
 
+    patches = [
+      # Remove after new release
+      (fetchpatch2 {
+        name = "fix-builds-on-debug-fs-kernels";
+        url = "https://github.com/sched-ext/scx/commit/3c09e8c8c62efd701107f4c2071211db02341d62.patch?full_index=1";
+        hash = "sha256-jLMlCKBYQKS6sf5pZy5z19iSmX9bu9rlXHmGVaxTOho=";
+      })
+    ];
+
     meta = {
       homepage = "https://github.com/sched-ext/scx";
       changelog = "https://github.com/sched-ext/scx/releases/tag/v${versionInfo.scx.version}";
diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index 84b07682015d..78861dfd5024 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -26,7 +26,7 @@ let
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "scx_cscheds";
-  inherit (scx-common) version src;
+  inherit (scx-common) version src patches;
 
   # scx needs specific commits of bpftool and libbpf
   # can be found in meson.build of scx src
diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 2e4cabfb95ea..fa002ea5811b 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "scx_rustscheds";
-  inherit (scx-common) version src;
+  inherit (scx-common) version src patches;
 
   useFetchCargoVendor = true;
   inherit (scx-common.versionInfo.scx) cargoHash;
diff --git a/pkgs/os-specific/linux/scx/version.json b/pkgs/os-specific/linux/scx/version.json
index 91b2346e4447..3b98f94a3f40 100644
--- a/pkgs/os-specific/linux/scx/version.json
+++ b/pkgs/os-specific/linux/scx/version.json
@@ -1,8 +1,8 @@
 {
   "scx": {
-    "version": "1.0.9",
-    "hash": "sha256-9F6/fkNnyHa9Ud7Kcp2TvRLQE/QEt/rDFETvwiPtx8E=",
-    "cargoHash": "sha256-0K9NyvCgS1Y/puDSFgGoZmGJ5u9E/lEcFuiBUHReC7g="
+    "version": "1.0.10",
+    "hash": "sha256-IJn3MAPEwxImHUfHV7zPNlAlHXvzOkH0S7eJDNnupf0=",
+    "cargoHash": "sha256-d0TvLhBaDgqi4/dtVgL+UOn78uaqSpdFxm4kBdVyCR4="
   },
   "bpftool": {
     "rev": "183e7010387d1fc9f08051426e9a9fbd5f8d409e",
