From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] chore(spliit): do not use build.env
Date: Sun, 30 Mar 2025 14:08:26 +0000
Message-ID: <394621.patch.2f0ca259540a@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/2f0ca259540ab3793fcc4ccc2a1a5d6f060a1ec3
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spliit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index e90d03865736..42905d5c2b79 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -21,8 +21,6 @@ buildNpmPackage rec {
 
   preBuild = ''
     prisma generate
-    # The build.env file is required for the building, during runtime it will not be used.
-    cp ./scripts/build.env .env
   '';
 
   npmDepsHash = "sha256-0wMd6bxWsIv90eHVt95Y8//AUERx2P9LpzeO05DIm1U=";
@@ -37,6 +35,10 @@ buildNpmPackage rec {
 
   env = {
     NEXT_TELEMETRY_DISABLED = 1;
+
+    # Mock values for build
+    POSTGRES_PRISMA_URL = "postgresql://postgres:1234@db";
+    POSTGRES_URL_NON_POOLING = "postgresql://postgres:1234@db";
   };
 
   postBuild = ''
