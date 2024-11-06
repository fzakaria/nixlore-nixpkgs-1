From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/66] python312Packages.devolo-plc-api: disable failing tests
Date: Wed, 06 Nov 2024 22:19:58 +0000
Message-ID: <354094.patch.f3e4138399f6@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/f3e4138399f644a9c840131eaede18f10bd0daf3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pytest-httpx upgrade caused a few request mismatches here and there.
---
 pkgs/development/python-modules/devolo-plc-api/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/devolo-plc-api/default.nix b/pkgs/development/python-modules/devolo-plc-api/default.nix
index da12ca39dbd0..d88de025c3fe 100644
--- a/pkgs/development/python-modules/devolo-plc-api/default.nix
+++ b/pkgs/development/python-modules/devolo-plc-api/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "protobuf>=4.22.0" "protobuf"
+      --replace-fail "protobuf>=4.22.0" "protobuf"
   '';
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -53,6 +53,11 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  disabledTests = [
+    # pytest-httpx compat issue
+    "test_wrong_password_type"
+  ];
+
   pythonImportsCheck = [ "devolo_plc_api" ];
 
   meta = with lib; {
