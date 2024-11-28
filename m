From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioresponses: 0.7.6 -> 0.7.7
Date: Thu, 28 Nov 2024 23:38:38 +0000
Message-ID: <360007.patch.5ce60ad15923@nixpkgs.nixlore.dev>
In-Reply-To: <360007@nixpkgs.nixlore.dev>
References: <360007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360007/commits/5ce60ad159238046b4523baeef910e3c24a31fbe
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioresponses/default.nix      | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 929432d91e74..880f7505c28b 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -19,25 +19,16 @@
 
 buildPythonPackage rec {
   pname = "aioresponses";
-  version = "0.7.6";
+  version = "0.7.7";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-95XZ29otYXdIQOfjL1Nm9FdS0a3Bt0yTYq/QFylsfuE=";
+    hash = "sha256-ZikvHVyUo8uYTzM22AZEYEKtsXNH0wifLTli3W5bpVo=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/pnuckowski/aioresponses/pull/262
-      name = "aiohttp-3.11.0-compat.patch";
-      url = "https://github.com/pnuckowski/aioresponses/commit/e909123c5a70180a54443899d26b44ada511cd39.patch";
-      hash = "sha256-i/2rPtX64buVrVDSdB06NMOJCTdgENsxZDyphXWRwJI=";
-    })
-  ];
-
   nativeBuildInputs = [
     pbr
     setuptools
@@ -53,9 +44,10 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Skip a test which makes requests to httpbin.org
+    # Skip tests which make requests to httpbin.org
     "test_address_as_instance_of_url_combined_with_pass_through"
     "test_pass_through_with_origin_params"
+    "test_pass_through_unmatched_requests"
   ];
 
   meta = {
