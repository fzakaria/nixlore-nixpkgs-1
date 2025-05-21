From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi-mail: 1.4.2 -> 1.5.0
Date: Wed, 21 May 2025 10:56:44 +0000
Message-ID: <409365.patch.07a6d5d9e4b1@nixpkgs.nixlore.dev>
In-Reply-To: <409365@nixpkgs.nixlore.dev>
References: <409365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409365/commits/07a6d5d9e4b1c6cf24e0f6f1717a377a1f34a9ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/1.5.0
---
 pkgs/development/python-modules/fastapi-mail/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index d0a0ebb50366..4fb8c7b1b621 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "fastapi-mail";
-  version = "1.4.2";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "sabuhish";
     repo = "fastapi-mail";
     tag = version;
-    hash = "sha256-QypW7yE5jBkS1Q4XPIOktWnCmCXGoUzZF/SdWmFsPX8=";
+    hash = "sha256-v8cf4GlYAdl5+iD7hJHW+FuDN/I/VygWaaZLEotDNCU=";
   };
 
   pythonRelaxDeps = [
@@ -64,6 +64,7 @@ buildPythonPackage rec {
     # Tests require access to /etc/resolv.conf
     "test_default_checker"
     "test_redis_checker"
+    "test_local_hostname_resolving"
   ];
 
   pythonImportsCheck = [ "fastapi_mail" ];
@@ -72,7 +73,7 @@ buildPythonPackage rec {
     description = "Module for sending emails and attachments";
     homepage = "https://github.com/sabuhish/fastapi-mail";
     changelog = "https://github.com/sabuhish/fastapi-mail/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
