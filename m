From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.python-telegram-bot: specify optional dependencies
Date: Sun, 21 Jul 2024 10:08:10 +0000
Message-ID: <328875.patch.f9a2047b0307@nixpkgs.nixlore.dev>
In-Reply-To: <328875@nixpkgs.nixlore.dev>
References: <328875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328875/commits/f9a2047b0307d2798257daa79bda7fe582717d32
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-telegram-bot/default.nix           | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 7d7ebd0c1f4c..354c97ffc4e4 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -5,6 +5,7 @@
   beautifulsoup4,
   buildPythonPackage,
   cachetools,
+  cffi,
   cryptography,
   fetchFromGitHub,
   flaky,
@@ -14,6 +15,7 @@
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   pytz,
   setuptools,
@@ -37,13 +39,20 @@ buildPythonPackage rec {
   build-system = [ setuptools hatchling ];
 
   dependencies = [
-    aiolimiter
-    apscheduler
-    cachetools
-    cryptography
     httpx
-    pytz
-  ] ++ httpx.optional-dependencies.socks ++ httpx.optional-dependencies.http2;
+  ];
+
+  optional-dependencies = rec {
+    all = ext ++ http2 ++ passport ++ socks;
+    callback-data = [ cachetools ];
+    ext = callback-data ++ job-queue ++ rate-limiter ++ webhooks;
+    http2 = httpx.optional-dependencies.http2;
+    job-queue = [ apscheduler pytz ];
+    passport = [ cryptography ] ++ lib.optionals (pythonAtLeast "3.13") [ cffi ];
+    rate-limiter = [ aiolimiter ];
+    socks = httpx.optional-dependencies.socks;
+    webhooks = [ tornado ];
+  };
 
   nativeCheckInputs = [
     beautifulsoup4
@@ -52,8 +61,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytest-xdist
     pytestCheckHook
-    tornado
-  ];
+  ] ++ optional-dependencies.all;
 
   pythonImportsCheck = [ "telegram" ];
 
