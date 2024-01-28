From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] treewide: add missing checkInputs and setup test environment for Go packages
Date: Sun, 28 Jan 2024 16:39:13 +0000
Message-ID: <284568.patch.866b72be6c09@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568/commits/866b72be6c095fa6a041d635776745c3904712bc
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossplane-cli/package.nix        |  4 ++++
 pkgs/development/tools/database/atlas/default.nix | 11 ++++++++++-
 pkgs/tools/admin/clair/default.nix                |  4 ++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
index ef1d14299b5b..a7ffcb105abd 100644
--- a/pkgs/by-name/cr/crossplane-cli/package.nix
+++ b/pkgs/by-name/cr/crossplane-cli/package.nix
@@ -27,6 +27,10 @@ buildGoModule rec {
 
   subPackages = [ "cmd/crank" ];
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
   postInstall = ''
     mv $out/bin/crank $out/bin/crossplane
   '';
diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
index 7d275071ee4a..45417609d149 100644
--- a/pkgs/development/tools/database/atlas/default.nix
+++ b/pkgs/development/tools/database/atlas/default.nix
@@ -1,4 +1,11 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, atlas }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, testers
+, git
+, atlas
+}:
 
 buildGoModule rec {
   pname = "atlas";
@@ -22,6 +29,8 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  nativeCheckInputs = [ git ];
+
   postInstall = ''
     installShellCompletion --cmd atlas \
       --bash <($out/bin/atlas completion bash) \
diff --git a/pkgs/tools/admin/clair/default.nix b/pkgs/tools/admin/clair/default.nix
index 24e9640bc9ca..3a89ccbcc0e7 100644
--- a/pkgs/tools/admin/clair/default.nix
+++ b/pkgs/tools/admin/clair/default.nix
@@ -34,6 +34,10 @@ buildGoModule rec {
     "-X main.Version=${version}"
   ];
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/clair \
       --prefix PATH : "${lib.makeBinPath [ rpm xz ]}"
