From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] fix for fresh cli build test
Date: Thu, 15 May 2025 19:12:22 +0000
Message-ID: <407434.patch.7a2ffb98dea4@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/7a2ffb98dea497b588d468b78640c2e5bb41aaac
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 4 ++++
 pkgs/test/build-deno-package/external/default.nix   | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 61cde63c3c20..ccf5fdbb1dc0 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -124,6 +124,10 @@
                 find -L ./node_modules -name 'node_analysis_cache_v2' -type f | xargs rm -f
                 find -L ./node_modules -name v8_code_cache_v2 -type f | xargs rm -f
                 rm -f ./node_modules/.deno/.deno.lock.poll
+
+                # sometimes a .deno dir is slipped into a node_modules package
+                # it's unclear why. but it can just be deleted
+                rm -rf ./node_modules/*/.deno/
               fi
 
               rm -f "$DENO_DIR"/dep_analysis_cache_v2-shm
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
index 4eb0b5d9eec0..815912799a86 100644
--- a/pkgs/test/build-deno-package/external/default.nix
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -16,7 +16,7 @@
   fresh-init-cli-linux = buildDenoPackage {
     pname = "fresh-init-cli";
     version = "";
-    denoDepsHash = "sha256-ycSMUyY7xj+o9gIVwUWbcoN+5Gf27P2x0dFUmtWGGlQ=";
+    denoDepsHash = "sha256-g+/W0d3PG5QJlxyhKfSUXpnk4qcrew5BwZMvRvJGDzM=";
     src = fetchFromGitHub {
       owner = "denoland";
       repo = "fresh";
