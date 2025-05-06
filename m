From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mocket: 3.13.4 -> 3.13.5
Date: Tue, 06 May 2025 05:15:41 +0000
Message-ID: <404560.patch.c80d8dec33ba@nixpkgs.nixlore.dev>
In-Reply-To: <404560@nixpkgs.nixlore.dev>
References: <404560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404560/commits/c80d8dec33ba07176126927b3fe56390077cc691
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mocket/default.nix         | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index f4f048060795..cbd4243c8254 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -36,12 +36,12 @@
 
 buildPythonPackage rec {
   pname = "mocket";
-  version = "3.13.4";
+  version = "3.13.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KoZ2V0M4ezW58c65wc9vJHrYMZ2ywKUjCOietKYS94Q=";
+    hash = "sha256-sc1SPBBjRK1+XhHSWHT/QR8XfSjTyjTbdqrr0f+SC84=";
   };
 
   build-system = [ hatchling ];
@@ -79,20 +79,15 @@ buildPythonPackage rec {
 
   _darwinAllowLocalNetworking = true;
 
-  disabledTests =
-    [
-      # tests that require network access (like DNS lookups)
-      "test_truesendall_with_dump_from_recording"
-      "test_aiohttp"
-      "test_asyncio_record_replay"
-      "test_gethostbyname"
-      # httpx read failure
-      "test_no_dangling_fds"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # fails on darwin due to upstream bug: https://github.com/mindflayer/python-mocket/issues/287
-      "test_httprettish_httpx_session"
-    ];
+  disabledTests = [
+    # tests that require network access (like DNS lookups)
+    "test_truesendall_with_dump_from_recording"
+    "test_aiohttp"
+    "test_asyncio_record_replay"
+    "test_gethostbyname"
+    # httpx read failure
+    "test_no_dangling_fds"
+  ];
 
   pythonImportsCheck = [ "mocket" ];
 
