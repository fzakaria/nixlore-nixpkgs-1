From: "Remy van Velthuijsen" <remy@remysplace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: install autocompletion scripts
Date: Tue, 25 Feb 2025 07:30:50 +0000
Message-ID: <384953.patch.86275edcced7@nixpkgs.nixlore.dev>
In-Reply-To: <384953@nixpkgs.nixlore.dev>
References: <384953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384953/commits/86275edcced7a1f81344d9ab87eecee6b158d732
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 1508c5c40c22..05a968477ddf 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -1,4 +1,12 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, ddev }:
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  ddev,
+}:
 
 buildGoModule rec {
   pname = "ddev";
@@ -11,6 +19,10 @@ buildGoModule rec {
     hash = "sha256-Bvp1mx07PXnLChmbaiBv2wnoN/oAZED5xQSoKMUo9tY=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   vendorHash = null;
 
   ldflags = [
@@ -22,6 +34,17 @@ buildGoModule rec {
   # Tests need docker.
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # DDEV will try to create $HOME/.ddev, so we set $HOME to a temporary
+    # directory.
+    export HOME=$(mktemp -d)
+    $out/bin/ddev_gen_autocomplete
+    installShellCompletion --cmd ddev \
+      --bash .gotmp/bin/completions/ddev_bash_completion.sh \
+      --fish .gotmp/bin/completions/ddev_fish_completion.sh \
+      --zsh .gotmp/bin/completions/ddev_zsh_completion.sh
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = ddev;
     command = ''
