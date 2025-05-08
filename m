From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.posthog: unbreak, remove broken test
Date: Thu, 08 May 2025 21:29:04 +0000
Message-ID: <405374.patch.f7421375b638@nixpkgs.nixlore.dev>
In-Reply-To: <405374@nixpkgs.nixlore.dev>
References: <405374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405374/commits/f7421375b638be5cf2d82a34141fef2976a37114
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posthog/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index b04e5c841849..032cb278bd3e 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -62,11 +62,17 @@ buildPythonPackage rec {
     "test_flush_interval"
   ];
 
-  meta = with lib; {
+  disabledTestPaths = [
+    # Revisit this at the next version bump, issue open upstream
+    # See https://github.com/PostHog/posthog-python/issues/234
+    "posthog/test/ai/openai/test_openai.py"
+  ];
+
+  meta = {
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
     changelog = "https://github.com/PostHog/posthog-python/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ happysalada ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
