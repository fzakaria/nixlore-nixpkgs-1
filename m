From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.mirakuru: fix build on darwin in sandbox
Date: Thu, 03 Oct 2024 01:21:15 +0000
Message-ID: <346040.patch.d39b4c5e4c40@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/d39b4c5e4c40e1eb53a8cbeba972ee3613749388
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mirakuru/default.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
index 3a7e969c9a1b..58c74cd3cad1 100644
--- a/pkgs/development/python-modules/mirakuru/default.nix
+++ b/pkgs/development/python-modules/mirakuru/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -42,6 +43,20 @@ buildPythonPackage rec {
   ];
   pythonImportsCheck = [ "mirakuru" ];
 
+  # Necessary for the tests to pass on Darwin with sandbox enabled.
+  __darwinAllowLocalNetworking = true;
+
+  # Those are failing in the darwin sandbox with:
+  # > ps: %mem: requires entitlement
+  # > ps: vsz: requires entitlement
+  # > ps: rss: requires entitlement
+  # > ps: time: requires entitlement
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_forgotten_stop"
+    "test_mirakuru_cleanup"
+    "test_daemons_killing"
+  ];
+
   meta = with lib; {
     homepage = "https://pypi.org/project/mirakuru";
     description = "Process orchestration tool designed for functional and integration tests";
