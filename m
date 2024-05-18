From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.google-nest-sdm: 3.0.4 -> 4.0.0
Date: Sat, 18 May 2024 20:28:53 +0000
Message-ID: <312737.patch.56164815432b@nixpkgs.nixlore.dev>
In-Reply-To: <312737@nixpkgs.nixlore.dev>
References: <312737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312737/commits/56164815432be1e6eacff20e66da646566af142d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/allenporter/python-google-nest-sdm/releases/tag/4.0.0
---
 .../python-modules/google-nest-sdm/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index 2fb82e23543f..1974db920c50 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -6,7 +6,7 @@
 , google-auth
 , google-auth-oauthlib
 , google-cloud-pubsub
-, pydantic
+, mashumaro
 , pytest-aiohttp
 , pytest-asyncio
 , pytestCheckHook
@@ -17,16 +17,16 @@
 
 buildPythonPackage rec {
   pname = "google-nest-sdm";
-  version = "3.0.4";
+  version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "python-google-nest-sdm";
     rev = "refs/tags/${version}";
-    hash = "sha256-zYHrS9y15dcyDhOoky7sB2BYkpTL3PoyNbNewKKl19E=";
+    hash = "sha256-6I1iMu3YbWtBk/PwrX29lY7avCFq4VTwUTC23mcHtw4=";
   };
 
   build-system = [
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     google-auth
     google-auth-oauthlib
     google-cloud-pubsub
-    pydantic
+    mashumaro
     requests-oauthlib
   ];
 
