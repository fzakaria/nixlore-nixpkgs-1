From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 11.3.4 -> 11.3.5
Date: Fri, 28 Mar 2025 11:03:53 +0000
Message-ID: <393971.patch.8555ecf6f177@nixpkgs.nixlore.dev>
In-Reply-To: <393971@nixpkgs.nixlore.dev>
References: <393971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393971/commits/8555ecf6f177a2a1e0be311565fee85e0be51b68
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/grafana/releases/tag/v11.3.5
---
 pkgs/servers/monitoring/grafana/default.nix | 22 ++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 5287e1e631ec..1f7f307b0a10 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -19,9 +19,23 @@
   git,
 }:
 
+let
+  patchGoVersion = ''
+    find . -name go.mod -not -path "./.bingo/*" -print0 | while IFS= read -r -d ''' line; do
+      substituteInPlace "$line" \
+        --replace-fail "go 1.23.7" "go 1.23.6"
+    done
+    find . -name go.work -print0 | while IFS= read -r -d ''' line; do
+      substituteInPlace "$line" \
+        --replace-fail "go 1.23.7" "go 1.23.6"
+    done
+    substituteInPlace Makefile \
+      --replace-fail "GO_VERSION = 1.23.7" "GO_VERSION = 1.23.7"
+  '';
+in
 buildGoModule rec {
   pname = "grafana";
-  version = "11.3.4";
+  version = "11.3.5";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +47,7 @@ buildGoModule rec {
     owner = "grafana";
     repo = "grafana";
     rev = "v${version}";
-    hash = "sha256-+f2aI98NsuIoy5wT9UuFlgdzjamocswbmRtoQXTqulI=";
+    hash = "sha256-k1Sj2lGnM1t7N+T0gtbKLTSWcQOWYZu409qUHiY+c7Q=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -86,7 +100,9 @@ buildGoModule rec {
 
   disallowedRequisites = [ offlineCache ];
 
-  vendorHash = "sha256-m4Uu6cY9tT3Mn70xWqLz/8zom1koTL0uxyX/4Q5iBGY=";
+  postPatch = patchGoVersion;
+
+  vendorHash = "sha256-N74L2ZgRx4KmbihTYZ6XRLpQSZxr072ON46UwNKxzuE=";
 
   proxyVendor = true;
 
