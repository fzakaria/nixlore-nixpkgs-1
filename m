From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.logilab-common: fix test failure on Python 3.12
Date: Thu, 02 May 2024 21:50:05 +0000
Message-ID: <308627.patch.fe32cf5c0e00@nixpkgs.nixlore.dev>
In-Reply-To: <308627@nixpkgs.nixlore.dev>
References: <308627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308627/commits/fe32cf5c0e007f1bfc7a72c69164ec88689cb878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logilab/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/logilab/common.nix b/pkgs/development/python-modules/logilab/common.nix
index 57c65a703824..cd700626cdd8 100644
--- a/pkgs/development/python-modules/logilab/common.nix
+++ b/pkgs/development/python-modules/logilab/common.nix
@@ -4,6 +4,7 @@
 , importlib-metadata
 , mypy-extensions
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 , pytz
 , setuptools
@@ -22,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-ojvR2k3Wpj5Ej0OS57I4aFX/cGFVeL/PmT7riCTelws=";
   };
 
+  postPatch = lib.optionals (pythonAtLeast "3.12") ''
+    substituteInPlace logilab/common/testlib.py \
+      --replace-fail "_TextTestResult" "TextTestResult"
+  '';
+
   build-system = [
     setuptools
   ];
