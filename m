From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-crc32c: 1.5.0 -> 1.6.0
Date: Wed, 04 Sep 2024 08:37:50 +0000
Message-ID: <339485.patch.668adf4aae10@nixpkgs.nixlore.dev>
In-Reply-To: <339485@nixpkgs.nixlore.dev>
References: <339485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339485/commits/668adf4aae1049d9245b07d78ed1d3ad1d386a63
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-crc32c/compare/refs/tags/v1.5.0...v1.6.0

Changelog: https://github.com/googleapis/python-crc32c/blob/v1.6.0/CHANGELOG.md
---
 .../python-modules/google-crc32c/default.nix     | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
index fc6bcf95b4a2..4f2614dda641 100644
--- a/pkgs/development/python-modules/google-crc32c/default.nix
+++ b/pkgs/development/python-modules/google-crc32c/default.nix
@@ -1,24 +1,27 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   cffi,
   crc32c,
+  fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "google-crc32c";
-  version = "1.5.0";
-  format = "setuptools";
+  version = "1.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-crc32c";
-    rev = "v${version}";
-    hash = "sha256-Tx7UBIwKzSBbpuqdqGiXTbmBE+1MDRknVe3Zee0UHKQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uGW4gWIpTVQ+f52WBA9H+K3+sHNa4JdgO9qi1Ds7WEU=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ crc32c ];
 
   propagatedBuildInputs = [ cffi ];
@@ -34,8 +37,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "google_crc32c" ];
 
   meta = with lib; {
-    homepage = "https://github.com/googleapis/python-crc32c";
     description = "Wrapper the google/crc32c hardware-based implementation of the CRC32C hashing algorithm";
+    homepage = "https://github.com/googleapis/python-crc32c";
+    changelog = "https://github.com/googleapis/python-crc32c/blob/v${version}/CHANGELOG.md";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ freezeboy ];
   };
