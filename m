From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.requests-ratelimiter: 0.6.0 -> 0.7.0
Date: Sun, 11 Aug 2024 14:00:14 +0000
Message-ID: <333913.patch.109351ef3814@nixpkgs.nixlore.dev>
In-Reply-To: <333913@nixpkgs.nixlore.dev>
References: <333913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333913/commits/109351ef381480ff0bfac548c0dd5dea53c3799e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JWCook/requests-ratelimiter/compare/refs/tags/v0.6.0...v0.7.0

Changelog: https://github.com/JWCook/requests-ratelimiter/blob/refs/tags/v0.7.0/HISTORY.md
---
 .../requests-ratelimiter/default.nix            | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/requests-ratelimiter/default.nix b/pkgs/development/python-modules/requests-ratelimiter/default.nix
index 11d85a560525..8c95037aef9a 100644
--- a/pkgs/development/python-modules/requests-ratelimiter/default.nix
+++ b/pkgs/development/python-modules/requests-ratelimiter/default.nix
@@ -4,39 +4,44 @@
   fetchFromGitHub,
   poetry-core,
   pyrate-limiter,
-  requests,
   pytestCheckHook,
+  pythonOlder,
   requests-mock,
+  requests,
+  requests-cache,
 }:
 
 buildPythonPackage rec {
   pname = "requests-ratelimiter";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "JWCook";
     repo = "requests-ratelimiter";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ctCD+vlV90KCO7DdPUZJipBC/lz6NXx0gYuHHrs22IY=";
+    hash = "sha256-DS4BzS8AD4axniyV6jVYXWZ6cQLvMPp8tdGoBhYu51o=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyrate-limiter
     requests
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    requests-cache
     requests-mock
   ];
 
   pythonImportsCheck = [ "requests_ratelimiter" ];
 
   meta = with lib; {
-    description = "Easy rate-limiting for python requests";
+    description = "Module for rate-limiting for requests";
     homepage = "https://github.com/JWCook/requests-ratelimiter";
     changelog = "https://github.com/JWCook/requests-ratelimiter/blob/${src.rev}/HISTORY.md";
     license = licenses.mit;
