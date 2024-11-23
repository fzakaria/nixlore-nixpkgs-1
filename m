From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.oddsprout: fix test on darwin
Date: Sat, 23 Nov 2024 19:21:39 +0000
Message-ID: <358547.patch.020446415171@nixpkgs.nixlore.dev>
In-Reply-To: <358547@nixpkgs.nixlore.dev>
References: <358547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358547/commits/020446415171e24e171adb53b636b8330818c83e
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oddsprout/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
index 4f948f8dec59..d4a9704f1dae 100644
--- a/pkgs/development/python-modules/oddsprout/default.nix
+++ b/pkgs/development/python-modules/oddsprout/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
@@ -30,6 +31,15 @@ buildPythonPackage rec {
     ixia
   ];
 
+  patches = [
+    # https://github.com/trag1c/oddsprout/pull/8
+    (fetchpatch2 {
+      name = "allow-periods-in-path.patch";
+      url = "https://github.com/trag1c/oddsprout/commit/59713a797e7748d48f59f92397981c93a81f2c28.patch";
+      hash = "sha256-GAIQQi5s4D6KbTSgmP2hlBizLATxtJ/hzpWqPX4O0U4=";
+    })
+  ];
+
   # has one test `test_main_recursion_error`
   # that has a very low (~1%) but nonzero chance to fail,
   # this is known upstream (https://github.com/trag1c/oddsprout/issues/5)
