From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-heif: fix build on Darwin
Date: Fri, 10 Nov 2023 14:07:50 +0000
Message-ID: <266674.patch.f10102f5ec76@nixpkgs.nixlore.dev>
In-Reply-To: <266674@nixpkgs.nixlore.dev>
References: <266674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266674/commits/f10102f5ec769bbe05f39b1744469e6dec31cd2e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the failing test because opencv fails to fail to open.
---
 pkgs/development/python-modules/pillow-heif/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 6edc041ed481..454fd99c4251 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 
@@ -56,6 +57,11 @@ buildPythonPackage rec {
     "pillow_heif"
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # opencv fails to crash, causing the test to fail.
+    "test_opencv_crash"
+  ];
+
   nativeCheckInputs = [
     opencv4
     numpy
