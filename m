From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Make test failures stop the build
Date: Sun, 01 Jun 2025 09:01:41 +0000
Message-ID: <412879.patch.b231dda38dec@nixpkgs.nixlore.dev>
In-Reply-To: <412879@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879/commits/b231dda38decbf19a78ff007171d015fa1d0ff49
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modularcalculator/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
index 8fa842c828d5..c6c12947e578 100644
--- a/pkgs/development/python-modules/modularcalculator/default.nix
+++ b/pkgs/development/python-modules/modularcalculator/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
     strct
   ];
 
+  postPatch = ''
+    sed -i 's/unittest.main(exit=False)/unittest.main(exit=True)/g' tests/testrunner.py
+  '';
+
   checkPhase = ''
     PYTHONPATH=$PYTHONPATH:$PWD ${python.interpreter} tests/tests.py
   '';
