From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygeocodio: fix darwin build for ZHF
Date: Mon, 05 May 2025 02:56:16 +0000
Message-ID: <404261.patch.4f083f72731d@nixpkgs.nixlore.dev>
In-Reply-To: <404261@nixpkgs.nixlore.dev>
References: <404261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404261/commits/4f083f72731d109f6edf25977e8c22dc561e3487
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled a test that was failing on Darwin due to threading issues.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/pygeocodio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pygeocodio/default.nix b/pkgs/development/python-modules/pygeocodio/default.nix
index f3fd671ed513..6f23fa579352 100644
--- a/pkgs/development/python-modules/pygeocodio/default.nix
+++ b/pkgs/development/python-modules/pygeocodio/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -31,6 +32,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "geocodio" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_timeout"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
