From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gcp-storage-emulator: clean up
Date: Thu, 23 Jan 2025 09:27:56 +0000
Message-ID: <376058.patch.14b831c9a487@nixpkgs.nixlore.dev>
In-Reply-To: <376058@nixpkgs.nixlore.dev>
References: <376058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376058/commits/14b831c9a487f327185e839c94013ed19454e636
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gcp-storage-emulator/default.nix          | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/gcp-storage-emulator/default.nix b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
index ab67535edb8f..91d4d81042a9 100644
--- a/pkgs/development/python-modules/gcp-storage-emulator/default.nix
+++ b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
@@ -3,14 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
-  flake8,
   fs,
   google-cloud-storage,
   google-crc32c,
-  pytest,
   pytestCheckHook,
-  pytest-cov,
+  pytest-cov-stub,
   requests,
 }:
 
@@ -22,23 +19,23 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "oittaa";
     repo = "gcp-storage-emulator";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Lp9Wvod0wSE2+cnvLXguhagT30ax9TivyR8gC/kB7w0=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
-  nativeCheckInputs = [
-    flake8
+  dependencies = [
     fs
-    google-cloud-storage
     google-crc32c
-    pytest
+  ];
+
+  nativeCheckInputs = [
+    google-cloud-storage
+    pytest-cov-stub
     pytestCheckHook
-    pytest-cov
     requests
   ];
 
@@ -51,5 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/oittaa/gcp-storage-emulator";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "gcp-storage-emulator";
   };
 }
