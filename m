From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.0.13 -> 13.0.15; fixes CVE-2026-111006, CVE-2026-88965, CVE-2026-88965
Date: Fri, 11 Dec 2026 13:32:11 +0000
Message-ID: <600802.patch.e676c1e7368e@nixpkgs.nixlore.dev>
In-Reply-To: <600802@nixpkgs.nixlore.dev>
References: <600802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600802/commits/e676c1e7368e596e51b329744955954a2fc26e80
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.0.15
---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 9aca8f3e7e20..4e17cf46b969 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "13.0.13";
+  version = "13.0.15";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-buWU8wxzQdEKAL48X1KIfuElkncKnMLQwbXNjRu9myY=";
+    hash = "sha256-oBKr8Y0tcK2YfEI+socJzCc1tmbKD4C6IaJJUKNt830=";
   };
 
   patches = [
@@ -55,12 +55,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-D2jlY5poFvLG+oafDomerJzkfnMhY4tu0wYjw8vjVxw=";
+    hash = "sha256-ao5EFOME+F9SERu5WqWdTWsUzvTnC7LMCRfFV635fXU=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-Aug26G6cuROddjz2Tu2TC87efxnKy0kpwWJChlEJaOA=";
+  vendorHash = "sha256-9ZnVC/7hMhVFUyUd07Bh2i+7esTGVOdBvXqz2ssjKxU=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
