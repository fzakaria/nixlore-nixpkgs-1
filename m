From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbf: Workaround broken build on Darwin
Date: Sun, 13 Oct 2024 07:36:21 +0000
Message-ID: <348204.patch.d6ca13034eca@nixpkgs.nixlore.dev>
In-Reply-To: <348204@nixpkgs.nixlore.dev>
References: <348204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348204/commits/d6ca13034eca1dd010f304461bf363998c425b8b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip test that fails on case-insensitive filesystems pending an upstream
fix (see issue linked in code).

(cherry picked from commit 4fdfab04387758a0e91e54073c5f5536883045ca)
---
 pkgs/development/python-modules/dbf/darwin.patch | 12 ++++++++++++
 pkgs/development/python-modules/dbf/default.nix  |  3 +++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbf/darwin.patch

diff --git a/pkgs/development/python-modules/dbf/darwin.patch b/pkgs/development/python-modules/dbf/darwin.patch
new file mode 100644
index 000000000000..92c96c7f1c98
--- /dev/null
+++ b/pkgs/development/python-modules/dbf/darwin.patch
@@ -0,0 +1,12 @@
+diff --git a/dbf/test.py b/dbf/test.py
+index 117f611..34a9507 100755
+--- a/dbf/test.py
++++ b/dbf/test.py
+@@ -4814,6 +4814,7 @@ def test_index_search(self):
+         self.assertEqual(sorted.index_search('jul', partial=True), 9)
+         self.assertTrue(sorted.index_search('jul', partial=True))
+ 
++    @unittest.skipIf(sys.platform == 'darwin', 'fails on case-insensitive filesystems')
+     def test_mismatched_extensions(self):
+         old_memo_name = self.dbf_table._meta.memoname
+         new_memo_name = old_memo_name[:-3] + 'Dbt'
diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index 10c448335b8f..f6bb0282e8c8 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -19,6 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-MFEi1U0RNvrfDtV4HpvPgKTCibAh76z7Gnmj32IubYw=";
   };
 
+  # Workaround for https://github.com/ethanfurman/dbf/issues/48
+  patches = lib.optional python.stdenv.isDarwin ./darwin.patch;
+
   propagatedBuildInputs = [ aenum ];
 
   checkPhase = ''
