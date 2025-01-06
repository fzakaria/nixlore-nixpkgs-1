From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.subarulink: migrate to pytest-cov-stub
Date: Mon, 06 Jan 2025 12:52:26 +0000
Message-ID: <371429.patch.901090877fbf@nixpkgs.nixlore.dev>
In-Reply-To: <371429@nixpkgs.nixlore.dev>
References: <371429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371429/commits/901090877fbfc56c2aedead1d4e15537ba1c5a33
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subarulink/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index 47918d96bbbb..fc0e7c9d8ece 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -5,6 +5,7 @@
   cryptography,
   fetchFromGitHub,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -35,14 +36,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     cryptography
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--cov=subarulink" ""
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   preCheck = ''
