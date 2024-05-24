From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Changed drop of tests, plus do formatting
Date: Fri, 24 May 2024 07:11:18 +0000
Message-ID: <314208.patch.259f74762e3a@nixpkgs.nixlore.dev>
In-Reply-To: <314208@nixpkgs.nixlore.dev>
References: <314208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314208/commits/259f74762e3ae7d9a3e5dd41b6fa0c2f2f66a043
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-state-metrics/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
index 10cda9a1c203..f593de1f5866 100644
--- a/pkgs/by-name/ku/kube-state-metrics/package.nix
+++ b/pkgs/by-name/ku/kube-state-metrics/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
@@ -18,11 +17,10 @@ buildGoModule rec {
     sha256 = "sha256-EBSlufgzT4zgxTO5B0/RHHJJ2GgtU3U9ypd1QjC3knE=";
   };
 
-  excludedPackages = [ "./tools" ];
-
-  preCheck = ''
-    rm -r tests/e2e
-  '';
+  excludedPackages = [
+    "./tests/e2e"
+    "./tools"
+  ];
 
   meta = {
     homepage = "https://github.com/kubernetes/kube-state-metrics";
