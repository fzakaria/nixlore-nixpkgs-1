From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python313Packages.posthog: 3.8.3 -> 3.18.1
Date: Tue, 04 Mar 2025 01:46:52 +0000
Message-ID: <386892.patch.6c48714d9b99@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/6c48714d9b999f2750ad7fa4e312d9d09a604b2b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PostHog/posthog-python/blob/v3.18.1/CHANGELOG.md
---
 pkgs/development/python-modules/posthog/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 8e27c4e00d6b..98496c26958f 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -1,12 +1,15 @@
 {
   lib,
+  anthropic,
   backoff,
   buildPythonPackage,
+  distro,
   fetchFromGitHub,
   freezegun,
   mock,
   monotonic,
   openai,
+  parameterized,
   pytestCheckHook,
   python-dateutil,
   requests,
@@ -16,20 +19,21 @@
 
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
 
   dependencies = [
     backoff
+    distro
     monotonic
     python-dateutil
     requests
@@ -37,9 +41,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    anthropic
     freezegun
     mock
     openai
+    parameterized
     pytestCheckHook
   ];
 
@@ -59,7 +65,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
-    changelog = "https://github.com/PostHog/posthog-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/PostHog/posthog-python/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
