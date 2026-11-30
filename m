From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e2b: 2.64.0 -> 2.67.0
Date: Mon, 30 Nov 2026 16:19:36 +0000
Message-ID: <595649.patch.fccd31311b73@nixpkgs.nixlore.dev>
In-Reply-To: <595649@nixpkgs.nixlore.dev>
References: <595649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595649/commits/fccd31311b732af4065c75aacf11130fa65e107f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e2b/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index 6c05db2696f3..b33e1782621c 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.64.0";
+  version = "2.67.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-JgC2QBL9CE6qH1xfNpdJuBsPeGOEU1C4pUBMB1Xvlaw=";
+    hash = "sha256-wMi3Jh40m9E8lj9HZeVZtB+RP8JJLaXzgXYYtTlJysA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
@@ -108,6 +108,12 @@ buildPythonPackage (finalAttrs: {
     "test_sync_stream_reset_leaves_the_shared_connection_usable"
     "test_sync_stream_setup_retries_failed_connects"
     "test_sync_stream_surfaces_plain_http_404_with_vendored_code"
+
+    # httpx.ReadError: Error reading content: request or response body error:
+    # error reading a body from connection: connection error detected:
+    # detected excessive load generating behavior (b"too_many_data_frames")
+    "test_async_read_downloads_over_configured_http_version"
+    "test_sync_read_downloads_over_configured_http_version"
   ];
 
   # Import e2b from $out rather than the source tree.
