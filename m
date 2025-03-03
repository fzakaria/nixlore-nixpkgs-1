From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-image-renderer: 3.12.0 -> 3.12.1
Date: Mon, 03 Mar 2025 23:39:53 +0000
Message-ID: <386874.patch.93a58bbfed26@nixpkgs.nixlore.dev>
In-Reply-To: <386874@nixpkgs.nixlore.dev>
References: <386874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386874/commits/93a58bbfed265fa08be1b529111b18a5fdd98ba6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana-image-renderer/releases/tag/v3.12.1
(cherry picked from commit 7af2edac81239a50088c0e58200be17fcb8c354b)
---
 pkgs/by-name/gr/grafana-image-renderer/package.json | 3 ++-
 pkgs/by-name/gr/grafana-image-renderer/package.nix  | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.json b/pkgs/by-name/gr/grafana-image-renderer/package.json
index e662b6b4645c..b25b17da9fa6 100644
--- a/pkgs/by-name/gr/grafana-image-renderer/package.json
+++ b/pkgs/by-name/gr/grafana-image-renderer/package.json
@@ -53,7 +53,7 @@
     "@types/express": "^4.17.14",
     "@types/jest": "^29.5.12",
     "@types/jsdom": "20.0.0",
-    "@types/multer": "1.4.7",
+    "@types/multer": "^1.4.7",
     "@types/node": "^18.7.18",
     "@types/pixelmatch": "^5.2.6",
     "@types/supertest": "^2.0.15",
@@ -75,6 +75,7 @@
     "typescript": "4.8.3"
   },
   "resolutions": {
+    "@types/express": "^4.17.14",
     "xml2js": "^0.6.2"
   },
   "lint-staged": {
diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
index b611f476d891..1da7b4fc9b3d 100644
--- a/pkgs/by-name/gr/grafana-image-renderer/package.nix
+++ b/pkgs/by-name/gr/grafana-image-renderer/package.nix
@@ -14,18 +14,18 @@
 
 mkYarnPackage rec {
   pname = "grafana-image-renderer";
-  version = "3.12.0";
+  version = "3.12.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafana-image-renderer";
     rev = "v${version}";
-    hash = "sha256-iTWkr7mruGda7CVz0L6puHeObnogXHfqjF9KAY+ExJg=";
+    hash = "sha256-j01C5h8RKZi/jcJyzXqgw0sAiBdVphi1kLxgqygVhkg=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-h4i27yNnVU+h5/oboAq6S4+dqjkvJ6TFqtljM3ffgTI=";
+    hash = "sha256-eYn69tlwCu3ohSCFdifMifvLgHgogv9aq6n8N363Hbw=";
   };
 
   packageJSON = ./package.json;
