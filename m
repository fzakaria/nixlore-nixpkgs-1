From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.robotframework-databaselibrary: add missing dep
Date: Thu, 05 Jun 2025 15:17:18 +0000
Message-ID: <414258.patch.4191e1c7cc65@nixpkgs.nixlore.dev>
In-Reply-To: <414258@nixpkgs.nixlore.dev>
References: <414258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414258/commits/4191e1c7cc65370e52f7d107248afb9989837da7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix this build time error:

  ModuleNotFoundError: No module named 'assertionengine'
---
 .../python-modules/robotframework-databaselibrary/default.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
index 06982dfdded0..efc09a7c95f3 100644
--- a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   robotframework,
+  robotframework-assertion-engine,
   robotframework-excellib,
   pytestCheckHook,
 }:
@@ -27,6 +28,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     robotframework
+    robotframework-assertion-engine
     robotframework-excellib
   ];
 
