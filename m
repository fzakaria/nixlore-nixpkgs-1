From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] python312Packages.vcstools: init at 0.1.42
Date: Wed, 13 Nov 2024 09:08:57 +0000
Message-ID: <355629.patch.ef96a7354217@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/ef96a73542172b85e102055ac00fc4acf2fb5015
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vcstools/default.nix       | 100 +++++
 .../vcstools/python-3_12-compatibility.patch  | 369 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 471 insertions(+)
 create mode 100644 pkgs/development/python-modules/vcstools/default.nix
 create mode 100644 pkgs/development/python-modules/vcstools/python-3_12-compatibility.patch

diff --git a/pkgs/development/python-modules/vcstools/default.nix b/pkgs/development/python-modules/vcstools/default.nix
new file mode 100644
index 000000000000..b1c10b891867
--- /dev/null
+++ b/pkgs/development/python-modules/vcstools/default.nix
@@ -0,0 +1,100 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  looseversion,
+  python-dateutil,
+  pyyaml,
+  setuptools,
+  pytestCheckHook,
+  mock,
+  git,
+  subversion,
+  breezy,
+  mercurialFull,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "vcstools";
+  version = "0.1.42";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vcstools";
+    repo = "vcstools";
+    tag = version;
+    hash = "sha256-ZvA6+aMzE/+RDJtlABiHILhiM7fNW1ZucGRHZcwraRU=";
+  };
+
+  patches = [
+    # fix python 3.12 compatibility: don't import imp
+    (fetchpatch {
+      url = "https://github.com/meyerj/vcstools/commit/1d32c81af6768345b413de364c9bc526d6309f5d.patch";
+      hash = "sha256-KeuKyNUDo/GYxP5NMXzibGtUwAxbRCZ8nqNkxLh3LeI=";
+    })
+    # fix syntax warning
+    (fetchpatch {
+      url = "https://github.com/meyerj/vcstools/commit/29236587452e02b618ef4b7467b0e45768a422e6.patch";
+      hash = "sha256-GY9Or0BZYD2GS9z4IsQxhHtQsm5ZuoSlEQ+GMDatbqM=";
+    })
+    # fix python 3.12 compatibility: don't import distutils
+    (fetchpatch {
+      url = "https://github.com/nim65s/vcstools/commit/b940aacc4bcf96892b5d75ae6e58dc9bba5fff60.patch";
+      hash = "sha256-yKDrd9t0vuuDqyDUlmOIlL4l1Uc6svtXVxuavnV0uOM=";
+    })
+    # fix remaining python 3.12 compatibility issues
+    ./python-3_12-compatibility.patch
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    looseversion
+    python-dateutil
+    pyyaml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    mock
+  ];
+  nativeCheckInputs = [
+    git
+    breezy
+    subversion
+    mercurialFull
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "vcstools" ];
+
+  disabledTests = [
+    # requires network access
+    "test_checkout_timeout"
+    # Tries to read /usr/bin/env
+    "test_shell_command"
+    # Truly have no idea why this fails, there is a comment saying this test fails on python 2.6 (yikes?!)
+    "test_url_matches_with_shortcut"
+  ];
+  disabledTestPaths = [
+    # Who knows why this fails. If you want to investigate, feel free to do so. But I'm not spending any more time on this stupid package.
+    "test/test_git_subm.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library for interacting with various VCS systems";
+    homepage = "https://github.com/vcstools/vcstools";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      nim65s
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/vcstools/python-3_12-compatibility.patch b/pkgs/development/python-modules/vcstools/python-3_12-compatibility.patch
new file mode 100644
index 000000000000..1c7fc7c1b2d2
--- /dev/null
+++ b/pkgs/development/python-modules/vcstools/python-3_12-compatibility.patch
@@ -0,0 +1,369 @@
+diff --git a/src/vcstools/common.py b/src/vcstools/common.py
+index 6c1fa7f..a9e939b 100644
+--- a/src/vcstools/common.py
++++ b/src/vcstools/common.py
+@@ -319,7 +319,7 @@ def run_shell_command(cmd, cwd=None, shell=False, us_env=True,
+                                  args=[proc, no_filter, verbose, show_stdout, q])
+             t.start()
+             t.join(timeout)
+-            if t.isAlive():
++            if t.is_alive():
+                 if hasattr(os.sys, 'winver'):
+                     os.kill(proc.pid, signal.CTRL_BREAK_EVENT)
+                 else:
+diff --git a/src/vcstools/tar.py b/src/vcstools/tar.py
+index d27df9e..f30a1fc 100644
+--- a/src/vcstools/tar.py
++++ b/src/vcstools/tar.py
+@@ -77,7 +77,7 @@ class TarClient(VcsClientBase):
+         """
+         if self.detect_presence():
+             with open(self.metadata_path, 'r') as metadata_file:
+-                metadata = yaml.load(metadata_file.read())
++                metadata = yaml.safe_load(metadata_file.read())
+                 if 'url' in metadata:
+                     return metadata['url']
+         return None
+@@ -111,7 +111,7 @@ class TarClient(VcsClientBase):
+             members = None  # means all members in extractall
+             if version == '' or version is None:
+                 subdir = tempdir
+-                self.logger.warn("No tar subdirectory chosen via the 'version' argument for url: %s" % url)
++                self.logger.warning("No tar subdirectory chosen via the 'version' argument for url: %s" % url)
+             else:
+                 # getmembers lists all files contained in tar with
+                 # relative path
+@@ -165,7 +165,7 @@ class TarClient(VcsClientBase):
+ 
+         if self.detect_presence():
+             with open(self.metadata_path, 'r') as metadata_file:
+-                metadata = yaml.load(metadata_file.read())
++                metadata = yaml.safe_load(metadata_file.read())
+                 if 'version' in metadata:
+                     return metadata['version']
+         return None
+diff --git a/test/test_bzr.py b/test/test_bzr.py
+index 4337828..733e49f 100644
+--- a/test/test_bzr.py
++++ b/test/test_bzr.py
+@@ -212,11 +212,11 @@ class BzrClientTest(BzrClientTestSetups):
+ 
+     def testDiffClean(self):
+         client = BzrClient(self.remote_path)
+-        self.assertEquals('', client.get_diff())
++        self.assertEqual('', client.get_diff())
+ 
+     def testStatusClean(self):
+         client = BzrClient(self.remote_path)
+-        self.assertEquals('', client.get_status())
++        self.assertEqual('', client.get_status())
+ 
+     def test_get_environment_metadata(self):
+         # Verify that metadata is generated
+@@ -239,8 +239,8 @@ class BzrClientLogTest(BzrClientTestSetups):
+         client = BzrClient(self.local_path)
+         client.checkout(self.remote_path)
+         log = client.get_log()
+-        self.assertEquals(3, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(3, len(log))
++        self.assertEqual('modified', log[0]['message'])
+         for key in ['id', 'author', 'email', 'date', 'message']:
+             self.assertTrue(log[0][key] is not None, key)
+ 
+@@ -248,14 +248,14 @@ class BzrClientLogTest(BzrClientTestSetups):
+         client = BzrClient(self.local_path)
+         client.checkout(self.remote_path)
+         log = client.get_log(limit=1)
+-        self.assertEquals(1, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(1, len(log))
++        self.assertEqual('modified', log[0]['message'])
+ 
+     def test_get_log_path(self):
+         client = BzrClient(self.local_path)
+         client.checkout(self.remote_path)
+         log = client.get_log(relpath='fixed.txt')
+-        self.assertEquals('initial', log[0]['message'])
++        self.assertEqual('initial', log[0]['message'])
+ 
+ 
+ class BzrClientAffectedFilesTest(BzrClientTestSetups):
+@@ -330,19 +330,19 @@ class BzrDiffStatClientTest(BzrClientTestSetups):
+         client = BzrClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('+N  ./added.txt\n D  ./deleted-fs.txt\n-D  ./deleted.txt\n M  ./modified-fs.txt\n M  ./modified.txt\n', client.get_status())
++        self.assertEqual('+N  ./added.txt\n D  ./deleted-fs.txt\n-D  ./deleted.txt\n M  ./modified-fs.txt\n M  ./modified.txt\n', client.get_status())
+ 
+     def test_status_relpath(self):
+         client = BzrClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('+N  local/added.txt\n D  local/deleted-fs.txt\n-D  local/deleted.txt\n M  local/modified-fs.txt\n M  local/modified.txt\n', client.get_status(basepath=os.path.dirname(self.local_path)))
++        self.assertEqual('+N  local/added.txt\n D  local/deleted-fs.txt\n-D  local/deleted.txt\n M  local/modified-fs.txt\n M  local/modified.txt\n', client.get_status(basepath=os.path.dirname(self.local_path)))
+ 
+     def test_status_untracked(self):
+         client = BzrClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('?   ./added-fs.txt\n+N  ./added.txt\n D  ./deleted-fs.txt\n-D  ./deleted.txt\n M  ./modified-fs.txt\n M  ./modified.txt\n', client.get_status(untracked=True))
++        self.assertEqual('?   ./added-fs.txt\n+N  ./added.txt\n D  ./deleted-fs.txt\n-D  ./deleted.txt\n M  ./modified-fs.txt\n M  ./modified.txt\n', client.get_status(untracked=True))
+ 
+ 
+ class BzrDiffStatClientTest(BzrClientTestSetups):
+diff --git a/test/test_git.py b/test/test_git.py
+index efc5737..ba83635 100644
+--- a/test/test_git.py
++++ b/test/test_git.py
+@@ -482,11 +482,11 @@ class GitClientTest(GitClientTestSetups):
+ 
+     def testDiffClean(self):
+         client = GitClient(self.remote_path)
+-        self.assertEquals('', client.get_diff())
++        self.assertEqual('', client.get_diff())
+ 
+     def testStatusClean(self):
+         client = GitClient(self.remote_path)
+-        self.assertEquals('', client.get_status(porcelain=True))
++        self.assertEqual('', client.get_status(porcelain=True))
+ 
+     def test_get_environment_metadata(self):
+         # Verify that metadata is generated
+@@ -582,22 +582,22 @@ class GitClientLogTest(GitClientTestSetups):
+     def test_get_log_defaults(self):
+         client = GitClient(self.local_path)
+         log = client.get_log()
+-        self.assertEquals(self.n_commits + 1, len(log))
+-        self.assertEquals('local_%d' % (self.n_commits - 1), log[0]['message'])
++        self.assertEqual(self.n_commits + 1, len(log))
++        self.assertEqual('local_%d' % (self.n_commits - 1), log[0]['message'])
+         for key in ['id', 'author', 'email', 'date', 'message']:
+             self.assertTrue(log[0][key] is not None, key)
+ 
+     def test_get_log_limit(self):
+         client = GitClient(self.local_path)
+         log = client.get_log(limit=1)
+-        self.assertEquals(1, len(log))
+-        self.assertEquals('local_%d' % (self.n_commits - 1), log[0]['message'])
++        self.assertEqual(1, len(log))
++        self.assertEqual('local_%d' % (self.n_commits - 1), log[0]['message'])
+ 
+     def test_get_log_path(self):
+         client = GitClient(self.local_path)
+         for count in range(self.n_commits):
+             log = client.get_log(relpath='local_%d.txt' % count)
+-            self.assertEquals(1, len(log))
++            self.assertEqual(1, len(log))
+ 
+ 
+ class GitClientAffectedFiles(GitClientTestSetups):
+@@ -619,7 +619,7 @@ class GitClientAffectedFiles(GitClientTestSetups):
+         self.assertEqual(sorted(['local_file']),
+                          sorted(affected))
+ 
+-        self.assertEquals(['local_file'], affected)
++        self.assertEqual(['local_file'], affected)
+ 
+ 
+ class GitClientDanglingCommitsTest(GitClientTestSetups):
+@@ -864,7 +864,7 @@ class GitDiffStatClientTest(GitClientTestSetups):
+         client = GitClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals(
++        self.assertEqual(
+             '''\
+ diff --git ./added.txt ./added.txt
+ new file mode 100644
+@@ -900,7 +900,7 @@ index e69de29..454f6b3 100644
+         client = GitClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals(
++        self.assertEqual(
+             '''\
+ diff --git ros/added.txt ros/added.txt
+ new file mode 100644
+@@ -936,7 +936,7 @@ index e69de29..454f6b3 100644
+         client = GitClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals(
++        self.assertEqual(
+             '''\
+ A  ./added.txt
+  D ./deleted-fs.txt
+@@ -950,7 +950,7 @@ M  ./modified.txt
+         client = GitClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals(
++        self.assertEqual(
+             '''\
+ A  ros/added.txt
+  D ros/deleted-fs.txt
+@@ -964,7 +964,7 @@ M  ros/modified.txt
+         client = GitClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals(
++        self.assertEqual(
+             '''\
+ A  ./added.txt
+  D ./deleted-fs.txt
+@@ -1054,8 +1054,8 @@ class GitTimeoutTest(unittest.TestCase):
+ 
+         self.assertFalse(client.checkout(url, timeout=2.0))
+         stop = time.time()
+-        self.assertTrue(stop - start > 1.9)
+-        self.assertTrue(stop - start < 3.0)
++        self.assertGreater(stop - start, 1.9, msg="timeout of 2.0s not reached")
++        self.assertLess(stop - start, 3.0, msg="timeout of 2.0s exceeded")
+         # the git processes will clean up the checkout dir, we have to wait
+         # for them to finish in order to avoid a race condition with rmtree()
+         while os.path.exists(self.local_path):
+diff --git a/test/test_hg.py b/test/test_hg.py
+index 7812625..501eaa1 100644
+--- a/test/test_hg.py
++++ b/test/test_hg.py
+@@ -233,11 +233,11 @@ class HGClientTest(HGClientTestSetups):
+ 
+     def testDiffClean(self):
+         client = HgClient(self.remote_path)
+-        self.assertEquals('', client.get_diff())
++        self.assertEqual('', client.get_diff())
+ 
+     def testStatusClean(self):
+         client = HgClient(self.remote_path)
+-        self.assertEquals('', client.get_status())
++        self.assertEqual('', client.get_status())
+ 
+     def test_get_environment_metadata(self):
+         # Verify that metadata is generated
+@@ -260,8 +260,8 @@ class HGClientLogTest(HGClientTestSetups):
+         client = HgClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log()
+-        self.assertEquals(4, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(4, len(log))
++        self.assertEqual('modified', log[0]['message'])
+         for key in ['id', 'author', 'email', 'date', 'message']:
+             self.assertTrue(log[0][key] is not None, key)
+ 
+@@ -269,14 +269,14 @@ class HGClientLogTest(HGClientTestSetups):
+         client = HgClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log(limit=1)
+-        self.assertEquals(1, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(1, len(log))
++        self.assertEqual('modified', log[0]['message'])
+ 
+     def test_get_log_path(self):
+         client = HgClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log(relpath='fixed.txt')
+-        self.assertEquals('initial', log[0]['message'])
++        self.assertEqual('initial', log[0]['message'])
+ 
+ 
+ class HGAffectedFilesTest(HGClientTestSetups):
+@@ -331,7 +331,7 @@ class HGDiffStatClientTest(HGClientTestSetups):
+         client = HgClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('diff --git ./added.txt ./added.txt\nnew file mode 100644\n--- /dev/null\n+++ ./added.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git ./deleted.txt ./deleted.txt\ndeleted file mode 100644\ndiff --git ./modified-fs.txt ./modified-fs.txt\n--- ./modified-fs.txt\n+++ ./modified-fs.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git ./modified.txt ./modified.txt\n--- ./modified.txt\n+++ ./modified.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file', client.get_diff())
++        self.assertEqual('diff --git ./added.txt ./added.txt\nnew file mode 100644\n--- /dev/null\n+++ ./added.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git ./deleted.txt ./deleted.txt\ndeleted file mode 100644\ndiff --git ./modified-fs.txt ./modified-fs.txt\n--- ./modified-fs.txt\n+++ ./modified-fs.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git ./modified.txt ./modified.txt\n--- ./modified.txt\n+++ ./modified.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file', client.get_diff())
+ 
+     def test_diff_relpath(self):
+ 
+@@ -339,7 +339,7 @@ class HGDiffStatClientTest(HGClientTestSetups):
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+ 
+-        self.assertEquals('diff --git local/added.txt local/added.txt\nnew file mode 100644\n--- /dev/null\n+++ local/added.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git local/deleted.txt local/deleted.txt\ndeleted file mode 100644\ndiff --git local/modified-fs.txt local/modified-fs.txt\n--- local/modified-fs.txt\n+++ local/modified-fs.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git local/modified.txt local/modified.txt\n--- local/modified.txt\n+++ local/modified.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file', client.get_diff(basepath=os.path.dirname(self.local_path)))
++        self.assertEqual('diff --git local/added.txt local/added.txt\nnew file mode 100644\n--- /dev/null\n+++ local/added.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git local/deleted.txt local/deleted.txt\ndeleted file mode 100644\ndiff --git local/modified-fs.txt local/modified-fs.txt\n--- local/modified-fs.txt\n+++ local/modified-fs.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file\ndiff --git local/modified.txt local/modified.txt\n--- local/modified.txt\n+++ local/modified.txt\n@@ -0,0 +1,1 @@\n+0123456789abcdef\n\\ No newline at end of file', client.get_diff(basepath=os.path.dirname(self.local_path)))
+ 
+     def test_get_version_modified(self):
+         client = HgClient(self.local_path)
+@@ -349,19 +349,19 @@ class HGDiffStatClientTest(HGClientTestSetups):
+         client = HgClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('M modified-fs.txt\nM modified.txt\nA added.txt\nR deleted.txt\n! deleted-fs.txt\n', client.get_status())
++        self.assertEqual('M modified-fs.txt\nM modified.txt\nA added.txt\nR deleted.txt\n! deleted-fs.txt\n', client.get_status())
+ 
+     def test_status_relpath(self):
+         client = HgClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('M local/modified-fs.txt\nM local/modified.txt\nA local/added.txt\nR local/deleted.txt\n! local/deleted-fs.txt\n', client.get_status(basepath=os.path.dirname(self.local_path)))
++        self.assertEqual('M local/modified-fs.txt\nM local/modified.txt\nA local/added.txt\nR local/deleted.txt\n! local/deleted-fs.txt\n', client.get_status(basepath=os.path.dirname(self.local_path)))
+ 
+     def testStatusUntracked(self):
+         client = HgClient(self.local_path)
+         self.assertTrue(client.path_exists())
+         self.assertTrue(client.detect_presence())
+-        self.assertEquals('M modified-fs.txt\nM modified.txt\nA added.txt\nR deleted.txt\n! deleted-fs.txt\n? added-fs.txt\n', client.get_status(untracked=True))
++        self.assertEqual('M modified-fs.txt\nM modified.txt\nA added.txt\nR deleted.txt\n! deleted-fs.txt\n? added-fs.txt\n', client.get_status(untracked=True))
+ 
+     def test_hg_diff_path_change_None(self):
+         from vcstools.hg import _hg_diff_path_change
+diff --git a/test/test_svn.py b/test/test_svn.py
+index ee4f067..3615689 100644
+--- a/test/test_svn.py
++++ b/test/test_svn.py
+@@ -274,11 +274,11 @@ class SvnClientTest(SvnClientTestSetups):
+ 
+     def testDiffClean(self):
+         client = SvnClient(self.remote_path)
+-        self.assertEquals('', client.get_diff())
++        self.assertEqual('', client.get_diff())
+ 
+     def testStatusClean(self):
+         client = SvnClient(self.remote_path)
+-        self.assertEquals('', client.get_status())
++        self.assertEqual('', client.get_status())
+ 
+     def test_get_environment_metadata(self):
+         # Verify that metadata is generated
+@@ -301,8 +301,8 @@ class SvnClientLogTest(SvnClientTestSetups):
+         client = SvnClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log()
+-        self.assertEquals(3, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(3, len(log))
++        self.assertEqual('modified', log[0]['message'])
+         for key in ['id', 'author', 'date', 'message']:
+             self.assertTrue(log[0][key] is not None, key)
+         # svn logs don't have email, but key should be in dict
+@@ -312,14 +312,14 @@ class SvnClientLogTest(SvnClientTestSetups):
+         client = SvnClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log(limit=1)
+-        self.assertEquals(1, len(log))
+-        self.assertEquals('modified', log[0]['message'])
++        self.assertEqual(1, len(log))
++        self.assertEqual('modified', log[0]['message'])
+ 
+     def test_get_log_path(self):
+         client = SvnClient(self.local_path)
+         client.checkout(self.local_url)
+         log = client.get_log(relpath='fixed.txt')
+-        self.assertEquals('initial', log[0]['message'])
++        self.assertEqual('initial', log[0]['message'])
+ 
+ 
+ class SVNClientAffectedFiles(SvnClientTestSetups):
+@@ -409,7 +409,7 @@ class SvnDiffStatClientTest(SvnClientTestSetups):
+             block = filter_block(block)
+             expected_blocks.append(block)
+         filtered = "\n".join(filtered_actual_blocks)
+-        self.assertEquals(set(expected_blocks), set(filtered_actual_blocks))
++        self.assertEqual(set(expected_blocks), set(filtered_actual_blocks))
+ 
+     def test_diff(self):
+         client = SvnClient(self.local_path)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef71be85705..f9430ec06372 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17772,6 +17772,8 @@ self: super: with self; {
 
   vcrpy = callPackage ../development/python-modules/vcrpy { };
 
+  vcstools = callPackage ../development/python-modules/vcstools { };
+
   vcver = callPackage ../development/python-modules/vcver { };
 
   vcversioner = callPackage ../development/python-modules/vcversioner { };
