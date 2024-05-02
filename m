From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.elkm1-lib: 2.2.6 -> 2.2.7
Date: Thu, 02 May 2024 07:20:09 +0000
Message-ID: <308453.patch.10f483d2b95f@nixpkgs.nixlore.dev>
In-Reply-To: <308453@nixpkgs.nixlore.dev>
References: <308453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308453/commits/10f483d2b95f11b4de2adfeb87022b433c77001b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gwww/elkm1/compare/refs/tags/2.2.6...2.2.7

Changelog: https://github.com/gwww/elkm1/blob/2.2.7/CHANGELOG.md
---
 pkgs/development/python-modules/elkm1-lib/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index 534a32540290..6e3e88010f71 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , fetchpatch
 , poetry-core
-, pyserial-asyncio
+, pyserial-asyncio-fast
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "elkm1-lib";
-  version = "2.2.6";
+  version = "2.2.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "elkm1";
     rev = "refs/tags/${version}";
-    hash = "sha256-5Jmn/ywyg6fmp0ZxPf79ET+JWPF4VjDJMwj/qU6ckS0=";
+    hash = "sha256-5YdmZO/8HimQ9Ft/K/I6xu0Av2SjUBp3+poBe7aVUpM=";
   };
 
   build-system = [
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   dependencies = [
     async-timeout
-    pyserial-asyncio
+    pyserial-asyncio-fast
   ];
 
   nativeCheckInputs = [
