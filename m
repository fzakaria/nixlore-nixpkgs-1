From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python313Packages.posthog: 3.8.3 -> 3.18.1
Date: Fri, 07 Mar 2025 09:58:47 +0000
Message-ID: <387840.patch.0b80fcea084a@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/0b80fcea084a1ad8109872b35058c6cbdaf994b3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PostHog/posthog-python/blob/v3.18.1/CHANGELOG.md
---
 pkgs/development/python-modules/posthog/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 8e27c4e00d6b..47f5b6b4a0ae 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  anthropic,
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
@@ -7,6 +8,7 @@
   mock,
   monotonic,
   openai,
+  parameterized,
   pytestCheckHook,
   python-dateutil,
   requests,
@@ -16,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "posthog";
-  version = "3.8.3";
+  version = "3.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "v${version}";
-    hash = "sha256-s4MVpJb5sRe4TIW9Bb068JTnUkObGOG3VlbWVuPPTM4=";
+    hash = "sha256-1jJACzDf8J4Vsrvtj0PgeK1Ck2Bzy5ThHm0Ohd+LyYs=";
   };
 
   build-system = [ setuptools ];
@@ -37,9 +39,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    anthropic
     freezegun
     mock
     openai
+    parameterized
     pytestCheckHook
   ];
 
@@ -59,7 +63,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
-    changelog = "https://github.com/PostHog/posthog-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/PostHog/posthog-python/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
