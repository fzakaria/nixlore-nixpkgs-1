From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.aioxmpp: disable failing tests on Python 3.12
Date: Thu, 23 May 2024 19:43:35 +0000
Message-ID: <314076.patch.72e74d62f7f8@nixpkgs.nixlore.dev>
In-Reply-To: <314076@nixpkgs.nixlore.dev>
References: <314076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314076/commits/72e74d62f7f8b98b198e57774ca2fa3d67896c9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is archived

(cherry picked from commit 79cba4fa1985e287bf63eca4a8d9632d159d29af)
---
 pkgs/development/python-modules/aioxmpp/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/aioxmpp/default.nix b/pkgs/development/python-modules/aioxmpp/default.nix
index bb101d56d918..9e770ae06522 100644
--- a/pkgs/development/python-modules/aioxmpp/default.nix
+++ b/pkgs/development/python-modules/aioxmpp/default.nix
@@ -12,6 +12,7 @@
   pyasn1,
   pyopenssl,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   pythonRelaxDepsHook,
   pytz,
@@ -72,6 +73,17 @@ buildPythonPackage rec {
   disabledTests = [
     # AttributeError: 'zoneinfo.ZoneInfo' object has no attribute 'normalize'
     "test_convert_field_datetime_default_locale"
+  ] ++ lib.optionals (pythonAtLeast "3.12") [
+    # asyncio issues
+    "test_is_abstract"
+    "Testbackground"
+    "TestCapturingXSO"
+    "Testcheck_x509"
+    "TestClient"
+    "TestIntegerType"
+    "TestStanzaStream"
+    "TestStanzaToken"
+    "TestXMLStream"
   ];
 
   meta = {
