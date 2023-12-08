From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul/vault: pin updater to freely licensed versions
Date: Fri, 08 Dec 2023 18:53:39 +0000
Message-ID: <272974.patch.879a84f7f778@nixpkgs.nixlore.dev>
In-Reply-To: <272974@nixpkgs.nixlore.dev>
References: <272974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272974/commits/879a84f7f7785d57b984f5ee1b13365b27df465a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/consul/default.nix       | 12 ++++++++++--
 pkgs/tools/security/vault/default.nix | 12 +++++++++++-
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
index 2d449c531cc8..5895c5b306eb 100644
--- a/pkgs/servers/consul/default.nix
+++ b/pkgs/servers/consul/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
 
 buildGoModule rec {
   pname = "consul";
@@ -20,7 +20,15 @@ buildGoModule rec {
     hash = "sha256-XxT+66CNuDeVBoaNhlgET5bJYB/KDCjcO0RDmyI6S9o=";
   };
 
-  passthru.tests.consul = nixosTests.consul;
+  passthru = {
+    tests.consul = nixosTests.consul;
+
+    updateScript = nix-update-script {
+       extraArgs = [
+        "-vr" "v\(1\.16.*\)"
+       ];
+     };
+  };
 
   # This corresponds to paths with package main - normally unneeded but consul
   # has a split module structure in one repo
diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index c13f33f9115e..7cc674f3ea90 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -2,6 +2,7 @@
 , makeWrapper
 , gawk
 , glibc
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -40,7 +41,16 @@ buildGoModule rec {
       --prefix PATH ${lib.makeBinPath [ gawk glibc ]}
   '';
 
-  passthru.tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };
+
+  passthru = {
+    tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };
+
+    updateScript = nix-update-script {
+       extraArgs = [
+        "-vr" "v\(1\.14.*\)"
+       ];
+     };
+  };
 
   meta = with lib; {
     homepage = "https://www.vaultproject.io/";
