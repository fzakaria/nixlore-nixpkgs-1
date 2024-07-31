From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cron-descriptor: use unittestCheckHook
Date: Wed, 31 Jul 2024 09:41:24 +0000
Message-ID: <331241.patch.7a2890b5f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <331241@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241/commits/7a2890b5f5dc05dc45220649ec3a08cb3e47bbac
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cron-descriptor/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
index 8259c4bc238a..1bdf20d76d98 100644
--- a/pkgs/development/python-modules/cron-descriptor/default.nix
+++ b/pkgs/development/python-modules/cron-descriptor/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  python,
   fetchFromGitHub,
   buildPythonPackage,
+  unittestCheckHook,
   mock,
   setuptools,
 }:
@@ -25,11 +25,11 @@ buildPythonPackage rec {
   '';
 
   build-system = [ setuptools ];
-  checkInputs = [ mock ];
 
-  checkPhase = ''
-    ${python.interpreter} setup.py test
-  '';
+  nativeCheckInputs = [
+    mock
+    unittestCheckHook
+  ];
 
   pythonImportsCheck = [ "cron_descriptor" ];
 
