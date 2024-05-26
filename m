From: "Scott Dier" <scott@dier.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb_toolkit: Bump dependency cargo-pgrx to 0.11.3 to fix aarch64-linux build failure.
Date: Sun, 26 May 2024 09:59:53 +0000
Message-ID: <314812.patch.60c76ccddd91@nixpkgs.nixlore.dev>
In-Reply-To: <314812@nixpkgs.nixlore.dev>
References: <314812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314812/commits/60c76ccddd9175c5042b302e5fae6cdd4ceca283
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/timescaledb_toolkit.nix   | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index 96bff3fe20b3..8242fd9e11e7 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -1,15 +1,16 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , buildPgrxExtension
 , postgresql
 , nixosTests
-, cargo-pgrx_0_10_2
+, cargo-pgrx_0_11_3
 , fetchCrate
 , nix-update-script
 , stdenv
 }:
 
-(buildPgrxExtension.override { cargo-pgrx = cargo-pgrx_0_10_2; }) rec {
+(buildPgrxExtension.override { cargo-pgrx = cargo-pgrx_0_11_3; }) rec {
   inherit postgresql;
 
   pname = "timescaledb_toolkit";
@@ -22,7 +23,16 @@
     hash = "sha256-Lm/LFBkG91GeWlJL9RBqP8W0tlhBEeGQ6kXUzzv4xRE=";
   };
 
-  cargoHash = "sha256-LME8oftHmmiN8GU3eTBTSB6m0CE+KtDFRssL1g2Cjm8=";
+  # TODO: Remove this patch when upstream updates to a newer pgrx version.
+  cargoPatches = [
+    (fetchpatch {
+      name = "cargo-pgrx-0.11.3.patch";
+      url = "https://github.com/sdier/timescaledb-toolkit/commit/c05d87f33516a25a5346fe67ed43e98786204ab1.patch";
+      hash = "sha256-Y2mLI1cDmx47Kgf6f/FS1ziNtcGEju+wSkegl0qwOhE=";
+    })
+  ];
+
+  cargoHash = "sha256-3FJW7y+RH++6dkcs3CskKvPAmqpZX8rsBGoHcxUcQYY=";
   buildAndTestSubdir = "extension";
 
   passthru = {
