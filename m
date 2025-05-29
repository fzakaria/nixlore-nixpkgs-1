From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.weasyprint: add versionCheckHook
Date: Thu, 29 May 2025 21:54:06 +0000
Message-ID: <412183.patch.103f8664beee@nixpkgs.nixlore.dev>
In-Reply-To: <412183@nixpkgs.nixlore.dev>
References: <412183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412183/commits/103f8664beeefb344c6772804c99428b458b5bf9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weasyprint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 1061e7e56f47..77e64d1a0060 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -26,6 +26,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   replaceVars,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -69,8 +70,10 @@ buildPythonPackage rec {
     pkgs.ghostscript
     pytest-cov-stub
     pytestCheckHook
+    versionCheckHook
     writableTmpDirAsHomeHook
   ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = [
     # needs the Ahem font (fails on macOS)
