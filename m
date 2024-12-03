From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kind: add passthru.tests and clarify updateScript
Date: Tue, 03 Dec 2024 14:30:40 +0000
Message-ID: <361466.patch.6eb18c4f7087@nixpkgs.nixlore.dev>
In-Reply-To: <361466@nixpkgs.nixlore.dev>
References: <361466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361466/commits/6eb18c4f7087b5ed2dd20ae1d01ddbde5caab2f2
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kind/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ki/kind/package.nix b/pkgs/by-name/ki/kind/package.nix
index b71ae9742298..2824fcb7e854 100644
--- a/pkgs/by-name/ki/kind/package.nix
+++ b/pkgs/by-name/ki/kind/package.nix
@@ -3,6 +3,9 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  testers,
+  nix-update-script,
+  kind,
 }:
 
 buildGoModule rec {
@@ -41,6 +44,13 @@ buildGoModule rec {
       --zsh <($out/bin/kind completion zsh)
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = kind;
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Kubernetes IN Docker - local clusters for testing Kubernetes";
     homepage = "https://github.com/kubernetes-sigs/kind";
