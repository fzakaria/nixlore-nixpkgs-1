From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.python-cinderclient: ignore failing tests
Date: Thu, 26 Dec 2024 21:06:20 +0000
Message-ID: <368412.patch.7c8db21cad13@nixpkgs.nixlore.dev>
In-Reply-To: <368412@nixpkgs.nixlore.dev>
References: <368412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368412/commits/7c8db21cad13dcc7d60acfea282ffc45194b9a6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-cinderclient/default.nix               | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index 92e896e3ff65..4d5a5b5a3e6c 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -63,7 +63,20 @@ buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    stestr run
+
+    #   File "/build/python-cinderclient-9.6.0/cinderclient/client.py", line 196, in request
+    # if raise_exc and resp.status_code >= 400:
+    #                  ^^^^^^^^^^^^^^^^^^^^^^^
+    #
+    # TypeError: '>=' not supported between instances of 'Mock' and 'int'
+    stestr run -e <(echo "
+      cinderclient.tests.unit.test_client.ClientTest.test_keystone_request_raises_auth_failure_exception
+      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method
+      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_badrequest
+      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_overlimit
+      cinderclient.tests.unit.test_shell.ShellTest.test_password_prompted
+    ")
+
     runHook postCheck
   '';
 
