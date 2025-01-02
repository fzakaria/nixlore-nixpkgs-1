From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.google-auth: disable oauth2client tests
Date: Thu, 02 Jan 2025 16:58:18 +0000
Message-ID: <370302.patch.d68b6bc4405a@nixpkgs.nixlore.dev>
In-Reply-To: <370302@nixpkgs.nixlore.dev>
References: <370302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370302/commits/d68b6bc4405ae9aab54547f68d166839d8487f08
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests rely on oauth2client, which uses the dead and removed cgi
battery.
---
 pkgs/development/python-modules/google-auth/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 4813fd2f091e..b1acd525b6b8 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -17,6 +17,7 @@
   pytest-asyncio,
   pytest-localserver,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   pyu2f,
   requests,
@@ -100,6 +101,9 @@ buildPythonPackage rec {
     "tests/transport/test_requests.py"
     "tests/transport/test_urllib3.py"
     "tests/transport/test__custom_tls_signer.py"
+  ] ++ lib.optionals (pythonAtLeast "3.13") [
+    # oauth2client depends on the dead and remove cgi battery
+    "tests/test__oauth2client.py"
   ];
 
   __darwinAllowLocalNetworking = true;
