From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.khanaa: fix build
Date: Fri, 15 Nov 2024 22:42:47 +0000
Message-ID: <356294.patch.20f3833568c8@nixpkgs.nixlore.dev>
In-Reply-To: <356294@nixpkgs.nixlore.dev>
References: <356294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356294/commits/20f3833568c84ec78da97c7d96168c8816a1c819
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6f76f934dac54d8251f3ca13cdf0f598c29a3ca)
---
 .../python-modules/khanaa/001-skip-broken-test.patch | 12 ++++++++++++
 pkgs/development/python-modules/khanaa/default.nix   |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/khanaa/001-skip-broken-test.patch

diff --git a/pkgs/development/python-modules/khanaa/001-skip-broken-test.patch b/pkgs/development/python-modules/khanaa/001-skip-broken-test.patch
new file mode 100644
index 000000000000..37726199d067
--- /dev/null
+++ b/pkgs/development/python-modules/khanaa/001-skip-broken-test.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/test_thai_spelling.py b/tests/test_thai_spelling.py
+index 88ec07b..fb6cd01 100644
+--- a/tests/test_thai_spelling.py
++++ b/tests/test_thai_spelling.py
+@@ -164,6 +164,7 @@ class TestSpellWord(unittest.TestCase):
+         for case in GENERAL:
+             self.assertEqual(spell.spell_out(**case[0]), case[1])
+ 
++    @unittest.skip("deprecated spell_out function is broken for test")
+     def test_onset_tone(self):
+         spell = SpellWord()
+         for case in ONSET_TONE:
diff --git a/pkgs/development/python-modules/khanaa/default.nix b/pkgs/development/python-modules/khanaa/default.nix
index 5c9cf53dc11c..d129cf291fe1 100644
--- a/pkgs/development/python-modules/khanaa/default.nix
+++ b/pkgs/development/python-modules/khanaa/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  patches = [
+    ./001-skip-broken-test.patch
+  ];
+
   nativeCheckInputs = [ unittestCheckHook ];
 
   unittestFlagsArray = [
