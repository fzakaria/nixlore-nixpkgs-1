From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] fixed formatting issues, removed default.nix
Date: Wed, 02 Oct 2024 02:43:54 +0000
Message-ID: <345820.patch.4edddb97334a@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/4edddb97334a75e6dc8f3751e78bca1ee056113a
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canarytail/default.nix |  3 ---
 pkgs/by-name/ca/canarytail/package.nix | 21 +++++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/by-name/ca/canarytail/default.nix

diff --git a/pkgs/by-name/ca/canarytail/default.nix b/pkgs/by-name/ca/canarytail/default.nix
deleted file mode 100644
index 4af9bad1de85..000000000000
--- a/pkgs/by-name/ca/canarytail/default.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-with import <nixpkgs> {};
-
-callPackage ./package.nix {}
diff --git a/pkgs/by-name/ca/canarytail/package.nix b/pkgs/by-name/ca/canarytail/package.nix
index 738494281edf..c4e65ddddd07 100644
--- a/pkgs/by-name/ca/canarytail/package.nix
+++ b/pkgs/by-name/ca/canarytail/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, fetchpatch2
-, installShellFiles
-, go
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch2,
+  installShellFiles,
+  go,
 }:
 
 buildGoModule rec {
@@ -39,7 +40,11 @@ buildGoModule rec {
   proxyVendor = true;
   vendorHash = "sha256-5oxCi0A3yatnVdV1Nx7KBUgPbvB41VmjMgiqLpNl+oI=";
 
-  ldflags = [ "-s" "-w" "-X main.Version=v${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=v${version}"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
 
