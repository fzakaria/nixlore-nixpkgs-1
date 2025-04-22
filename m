From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sentry-sdk: disable test on darwin
Date: Tue, 22 Apr 2025 15:14:30 +0000
Message-ID: <400868.patch.ec9582b0c98f@nixpkgs.nixlore.dev>
In-Reply-To: <400868@nixpkgs.nixlore.dev>
References: <400868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400868/commits/ec9582b0c98f68ebd86fc57600602153ba5cd1cb
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 19e2b920e68d..656079d0d43f 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -62,6 +62,7 @@
   pytest-xdist,
   pytest-watch,
   responses,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -167,6 +168,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # darwin: 'profiler should not be running'
+    "tests/profiler/test_continuous_profiler.py"
+  ];
+
   disabledTests = [
     # depends on git revision
     "test_default_release"
