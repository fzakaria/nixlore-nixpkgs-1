From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: 1.7.7 -> 2.0.0
Date: Wed, 06 Nov 2024 12:35:23 +0000
Message-ID: <354002.patch.1413992f40fd@nixpkgs.nixlore.dev>
In-Reply-To: <354002@nixpkgs.nixlore.dev>
References: <354002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354002/commits/1413992f40fd343cbea4f325c2dd4c1b1121a37d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containerd/nerdctl/compare/v1.7.7...v2.0.0

Changelog: https://github.com/containerd/nerdctl/releases/tag/v2.0.0
---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 pkgs/by-name/ne/nerdctl/package.nix           | 61 ++++++++++++++-----
 2 files changed, 47 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 10f3ea319340..fd9707e9c98e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -225,6 +225,8 @@
 - The VirtualBox demo installer appliance has been removed.
   Please use the standard installer ISOs instead.
 
+- `nerdctl` has been updated to v2 but there are no obvious breaking changes or a migration guide.
+
 - `grafana` has been updated to version 11.1. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
 
 - `deno` has been updated to Deno 2, which has breaking changes.
diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 7d27205855c4..85c453e37c7d 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -1,30 +1,44 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, makeWrapper
-, installShellFiles
-, buildkit
-, cni-plugins
-, extraPackages ? [ ]
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  buildkit,
+  cni-plugins,
+  extraPackages ? [ ],
 }:
 
 buildGoModule rec {
   pname = "nerdctl";
-  version = "1.7.7";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-GHFs8QvLcXu+DZ851TCLI7EVc9wMS5fRC4TYBXzyv3Q=";
+    hash = "sha256-SYZikFZa2jcdPE4+POVdwlX9ugtgQyRJ252uWJvrgbo=";
   };
 
-  vendorHash = "sha256-5LRsT04T/CKv+YHaiM2g6giimWWXyzPju3iZuj2DfAY=";
+  vendorHash = "sha256-h8D1ESaqBsyAVR/hJNtuog/pRgcqLgR2xl5plkI2cic=";
 
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
-  ldflags = let t = "github.com/containerd/nerdctl/pkg/version"; in
-    [ "-s" "-w" "-X ${t}.Version=v${version}" "-X ${t}.Revision=<unknown>" ];
+  ldflags =
+    let
+      t = "github.com/containerd/nerdctl/v${lib.versions.major version}/pkg/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=v${version}"
+      "-X ${t}.Revision=<unknown>"
+    ];
+
+  subPackage = [ "./cmd/nerdctl" ];
 
   # Many checks require a containerd socket and running nerdctl after it's built
   doCheck = false;
@@ -54,7 +68,22 @@ buildGoModule rec {
     description = "Docker-compatible CLI for containerd";
     mainProgram = "nerdctl";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ developer-guy jk ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      developer-guy
+      jk
+    ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+
+      "aarch64-linux"
+      "armv7l-linux"
+
+      "powerpc64le-linux"
+      "riscv64-linux"
+      "s390x-linux"
+
+      "x86_64-freebsd"
+    ];
   };
 }
