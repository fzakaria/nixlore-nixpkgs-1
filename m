From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.pytestCheckHook: rename tests.basic -> tests.objprint
Date: Wed, 18 Jun 2025 13:02:29 +0000
Message-ID: <417836.patch.5320567923e8@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/5320567923e8493566efae3c20dc4a6174deac62
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 4982332e88d1..e7e46856686a 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -177,8 +177,9 @@ in
       };
       passthru = {
         tests = {
-          basic = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-basic-${previousPythonAttrs.pname}";
+          # Test Python package objprint
+          objprint = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-objprint-${previousPythonAttrs.pname}";
           });
           disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
             pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
