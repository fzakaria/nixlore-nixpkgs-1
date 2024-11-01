From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.cscheds: fix typo in name
Date: Fri, 01 Nov 2024 17:20:30 +0000
Message-ID: <352933.patch.768921f2492f@nixpkgs.nixlore.dev>
In-Reply-To: <352933@nixpkgs.nixlore.dev>
References: <352933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352933/commits/768921f2492f8c015c77e378a750293eb3402f6c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need a alias here, as it has been unstable for a few days.

If anyone thinks we should, I am happy to do so.

(cherry picked from commit 9aa0062f82240fb5b923b916af7dcb6694421e70)
---
 pkgs/os-specific/linux/scx/default.nix     |   2 +-
 pkgs/os-specific/linux/scx/scx_cscheds.nix | 109 +++++++++++++++++++++
 pkgs/os-specific/linux/scx/scx_csheds.nix  | 109 ---------------------
 pkgs/os-specific/linux/scx/scx_full.nix    |   2 +-
 4 files changed, 111 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/os-specific/linux/scx/scx_cscheds.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_csheds.nix

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index e064e45c50cb..881bf7a6add4 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -69,7 +69,7 @@ let
     { rlfifo = import ./scx_rlfifo; }
     { rustland = import ./scx_rustland; }
     { rusty = import ./scx_rusty; }
-    { csheds = import ./scx_csheds.nix; }
+    { cscheds = import ./scx_cscheds.nix; }
     { full = import ./scx_full.nix; }
   ];
 in
diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
new file mode 100644
index 000000000000..336b314ed38e
--- /dev/null
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  mkScxScheduler,
+  fetchFromGitHub,
+  writeShellScript,
+  bash,
+  meson,
+  ninja,
+  jq,
+  bpftools,
+  elfutils,
+  zlib,
+  libbpf,
+}:
+
+let
+  versionInfo = lib.importJSON ./version.json;
+
+  # scx needs a specific commit of bpftool
+  # can be found in meson.build of scx src
+  # grep 'bpftool_commit =' ./meson.build
+  bpftools_src = fetchFromGitHub {
+    owner = "libbpf";
+    repo = "bpftool";
+    inherit (versionInfo.bpftool) rev hash;
+    fetchSubmodules = true;
+  };
+
+  # scx needs a specific commit of bpftool
+  # this imitates the fetch_bpftool script in src/meson-scripts
+  fetchBpftool = writeShellScript "fetch_bpftool" ''
+    [ "$2" == '${bpftools_src.rev}' ] || exit 1
+    cd "$1"
+    cp --no-preserve=mode,owner -r "${bpftools_src}/" ./bpftool
+  '';
+
+  # Fixes a bug with the meson build script where it specifies
+  # /bin/bash twice in the script
+  misbehaviorBash = writeShellScript "bash" ''
+    shift 1
+    exec ${lib.getExe bash} "$@"
+  '';
+
+  # Won't build with stable libbpf, so use the latest commit
+  libbpf-git = libbpf.overrideAttrs (oldAttrs: {
+    src = fetchFromGitHub {
+      owner = "libbpf";
+      repo = "libbpf";
+      inherit (versionInfo.libbpf) rev hash;
+      fetchSubmodules = true;
+    };
+  });
+
+in
+mkScxScheduler "c" {
+  schedulerName = "scx_cscheds";
+
+  postPatch = ''
+    rm meson-scripts/fetch_bpftool
+    patchShebangs ./meson-scripts
+    cp ${fetchBpftool} meson-scripts/fetch_bpftool
+    substituteInPlace meson.build \
+      --replace-fail '[build_bpftool' "['${misbehaviorBash}', build_bpftool"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    jq
+  ] ++ bpftools.buildInputs ++ bpftools.nativeBuildInputs;
+
+  buildInputs = [
+    elfutils
+    zlib
+    libbpf-git
+  ];
+
+  mesonFlags = [
+    (lib.mapAttrsToList lib.mesonEnable {
+      # systemd unit is implemented in the nixos module
+      # upstream systemd files are a hassle to patch
+      "systemd" = false;
+      "openrc" = false;
+      # libbpf is already fetched as FOD
+      "libbpf_a" = false;
+      # not for nix
+      "libalpm" = false;
+    })
+    (lib.mapAttrsToList lib.mesonBool {
+      # needed libs are already fetched as FOD
+      "offline" = true;
+      # rust based schedulers are built seperately
+      "enable_rust" = false;
+    })
+  ];
+
+  hardeningDisable = [
+    "stackprotector"
+  ];
+
+  meta = {
+    description = "Sched-ext C userspace schedulers";
+    longDescription = ''
+      This includes C based schedulers such as scx_central, scx_flatcg,
+      scx_nest, scx_pair, scx_qmap, scx_simple, scx_userland.
+    '';
+  };
+}
diff --git a/pkgs/os-specific/linux/scx/scx_csheds.nix b/pkgs/os-specific/linux/scx/scx_csheds.nix
deleted file mode 100644
index 82d175141357..000000000000
--- a/pkgs/os-specific/linux/scx/scx_csheds.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  stdenv,
-  lib,
-  mkScxScheduler,
-  fetchFromGitHub,
-  writeShellScript,
-  bash,
-  meson,
-  ninja,
-  jq,
-  bpftools,
-  elfutils,
-  zlib,
-  libbpf,
-}:
-
-let
-  versionInfo = lib.importJSON ./version.json;
-
-  # scx needs a specific commit of bpftool
-  # can be found in meson.build of scx src
-  # grep 'bpftool_commit =' ./meson.build
-  bpftools_src = fetchFromGitHub {
-    owner = "libbpf";
-    repo = "bpftool";
-    inherit (versionInfo.bpftool) rev hash;
-    fetchSubmodules = true;
-  };
-
-  # scx needs a specific commit of bpftool
-  # this imitates the fetch_bpftool script in src/meson-scripts
-  fetchBpftool = writeShellScript "fetch_bpftool" ''
-    [ "$2" == '${bpftools_src.rev}' ] || exit 1
-    cd "$1"
-    cp --no-preserve=mode,owner -r "${bpftools_src}/" ./bpftool
-  '';
-
-  # Fixes a bug with the meson build script where it specifies
-  # /bin/bash twice in the script
-  misbehaviorBash = writeShellScript "bash" ''
-    shift 1
-    exec ${lib.getExe bash} "$@"
-  '';
-
-  # Won't build with stable libbpf, so use the latest commit
-  libbpf-git = libbpf.overrideAttrs (oldAttrs: {
-    src = fetchFromGitHub {
-      owner = "libbpf";
-      repo = "libbpf";
-      inherit (versionInfo.libbpf) rev hash;
-      fetchSubmodules = true;
-    };
-  });
-
-in
-mkScxScheduler "c" {
-  schedulerName = "scx_csheds";
-
-  postPatch = ''
-    rm meson-scripts/fetch_bpftool
-    patchShebangs ./meson-scripts
-    cp ${fetchBpftool} meson-scripts/fetch_bpftool
-    substituteInPlace meson.build \
-      --replace-fail '[build_bpftool' "['${misbehaviorBash}', build_bpftool"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    jq
-  ] ++ bpftools.buildInputs ++ bpftools.nativeBuildInputs;
-
-  buildInputs = [
-    elfutils
-    zlib
-    libbpf-git
-  ];
-
-  mesonFlags = [
-    (lib.mapAttrsToList lib.mesonEnable {
-      # systemd unit is implemented in the nixos module
-      # upstream systemd files are a hassle to patch
-      "systemd" = false;
-      "openrc" = false;
-      # libbpf is already fetched as FOD
-      "libbpf_a" = false;
-      # not for nix
-      "libalpm" = false;
-    })
-    (lib.mapAttrsToList lib.mesonBool {
-      # needed libs are already fetched as FOD
-      "offline" = true;
-      # rust based schedulers are built seperately
-      "enable_rust" = false;
-    })
-  ];
-
-  hardeningDisable = [
-    "stackprotector"
-  ];
-
-  meta = {
-    description = "Sched-ext C userspace schedulers";
-    longDescription = ''
-      This includes C based schedulers such as scx_central, scx_flatcg,
-      scx_nest, scx_pair, scx_qmap, scx_simple, scx_userland.
-    '';
-  };
-}
diff --git a/pkgs/os-specific/linux/scx/scx_full.nix b/pkgs/os-specific/linux/scx/scx_full.nix
index 48254ee4c2c8..33dd86b0687e 100644
--- a/pkgs/os-specific/linux/scx/scx_full.nix
+++ b/pkgs/os-specific/linux/scx/scx_full.nix
@@ -4,7 +4,7 @@
   scx,
   mkScxScheduler,
 }:
-scx.csheds.overrideAttrs (oldAttrs: {
+scx.cscheds.overrideAttrs (oldAttrs: {
   pname = "scx_full";
   postInstall =
     (oldAttrs.postInstall or "")
