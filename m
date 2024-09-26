From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vault: nixfmt
Date: Thu, 26 Sep 2024 02:24:59 +0000
Message-ID: <344555.patch.0421579b13c6@nixpkgs.nixlore.dev>
In-Reply-To: <344555@nixpkgs.nixlore.dev>
References: <344555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344555/commits/0421579b13c65d53caf75a686641716dd4a35440
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault/package.nix | 61 +++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 38b481cf28cf..f34203cf9669 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -1,7 +1,13 @@
-{ stdenv, lib, fetchFromGitHub, buildGoModule, installShellFiles, nixosTests
-, makeWrapper
-, gawk
-, glibc
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+  nixosTests,
+  makeWrapper,
+  gawk,
+  glibc,
 }:
 
 buildGoModule rec {
@@ -21,26 +27,44 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   tags = [ "vault" ];
 
   ldflags = [
-    "-s" "-w"
+    "-s"
+    "-w"
     "-X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev}"
     "-X github.com/hashicorp/vault/sdk/version.Version=${version}"
     "-X github.com/hashicorp/vault/sdk/version.VersionPrerelease="
   ];
 
-  postInstall = ''
-    echo "complete -C $out/bin/vault vault" > vault.bash
-    installShellCompletion vault.bash
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/vault \
-      --prefix PATH ${lib.makeBinPath [ gawk glibc ]}
-  '';
+  postInstall =
+    ''
+      echo "complete -C $out/bin/vault vault" > vault.bash
+      installShellCompletion vault.bash
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/vault \
+        --prefix PATH ${
+          lib.makeBinPath [
+            gawk
+            glibc
+          ]
+        }
+    '';
 
-  passthru.tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };
+  passthru.tests = {
+    inherit (nixosTests)
+      vault
+      vault-postgresql
+      vault-dev
+      vault-agent
+      ;
+  };
 
   meta = with lib; {
     homepage = "https://www.vaultproject.io/";
@@ -48,6 +72,13 @@ buildGoModule rec {
     changelog = "https://github.com/hashicorp/vault/blob/v${version}/CHANGELOG.md";
     license = licenses.bsl11;
     mainProgram = "vault";
-    maintainers = with maintainers; [ rushmorem lnl7 offline pradeepchhetri Chili-Man techknowlogick ];
+    maintainers = with maintainers; [
+      rushmorem
+      lnl7
+      offline
+      pradeepchhetri
+      Chili-Man
+      techknowlogick
+    ];
   };
 }
