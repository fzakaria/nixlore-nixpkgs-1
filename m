From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3.pytestCheckHook: add tests.pypck
Date: Wed, 18 Jun 2025 13:02:30 +0000
Message-ID: <417836.patch.10f8d8d28f4e@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/10f8d8d28f4e20699acd6f6384e43cf924a89343
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index e7e46856686a..26d5ed0e4b60 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -168,6 +168,7 @@ in
       # For package tests
       testers,
       objprint,
+      pypck,
     }:
     makePythonHook {
       name = "pytest-check-hook";
@@ -181,6 +182,10 @@ in
           objprint = objprint.overridePythonAttrs (previousPythonAttrs: {
             pname = "test-pytestCheckHook-objprint-${previousPythonAttrs.pname}";
           });
+          # Test Python package pypck, whose source module is defined under the project root instead of src/
+          pypck = pypck.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-pypck-${previousPythonAttrs.pname}";
+          });
           disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
             pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
             disabledTests = [
