From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.essentials: disable broken tests on darwin
Date: Fri, 02 May 2025 03:55:55 +0000
Message-ID: <403529.patch.f29ec1b3a1d3@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529/commits/f29ec1b3a1d37e7f0efdd4bdcfc2b181ae0b1f9e
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/essentials/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
index e94a3ccf98b8..f0174bb0a081 100644
--- a/pkgs/development/python-modules/essentials/default.nix
+++ b/pkgs/development/python-modules/essentials/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  stdenv,
   lib,
 }:
 buildPythonPackage rec {
@@ -21,6 +22,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # time.sleep(0.01) can be up to 0.05s on darwin
+    "test_stopwatch"
+    "test_stopwatch_with_context_manager"
+  ];
+
   pythonImportsCheck = [ "essentials" ];
 
   meta = with lib; {
