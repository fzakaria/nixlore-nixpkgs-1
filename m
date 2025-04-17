From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.rq: add versionCheckHook
Date: Thu, 17 Apr 2025 22:50:49 +0000
Message-ID: <399614.patch.16dbeb2d9412@nixpkgs.nixlore.dev>
In-Reply-To: <399614@nixpkgs.nixlore.dev>
References: <399614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399614/commits/16dbeb2d941248dbcd30da4092aa66bfeadc01fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index f21f69000ea5..36bdeab9fe76 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -17,6 +17,7 @@
   pytestCheckHook,
   redisTestHook,
   sentry-sdk,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -44,7 +45,9 @@ buildPythonPackage rec {
     pytestCheckHook
     redisTestHook
     sentry-sdk
+    versionCheckHook
   ];
+  versionCheckProgramArg = "--version";
 
   __darwinAllowLocalNetworking = true;
 
