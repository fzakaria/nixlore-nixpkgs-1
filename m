From: "Lucien Zimmermann" <lucien.zimmermann@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: fix test execution on build
Date: Sun, 24 Nov 2024 12:23:44 +0000
Message-ID: <358699.patch.2eb79beb0017@nixpkgs.nixlore.dev>
In-Reply-To: <358699@nixpkgs.nixlore.dev>
References: <358699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358699/commits/2eb79beb0017f04497d728878d24094d17bb650f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a226b64c71f5a793e3f51107b6e548889df11ad)
---
 .../gi/github-runner/patches/test-getsrcpath.patch  | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/patches/test-getsrcpath.patch b/pkgs/by-name/gi/github-runner/patches/test-getsrcpath.patch
index c4c571cc78e2..c169f0af3913 100644
--- a/pkgs/by-name/gi/github-runner/patches/test-getsrcpath.patch
+++ b/pkgs/by-name/gi/github-runner/patches/test-getsrcpath.patch
@@ -1,11 +1,14 @@
 --- a/src/Test/L0/TestUtil.cs
 +++ b/src/Test/L0/TestUtil.cs
-@@ -29,7 +29,7 @@
+@@ -27,11 +27,8 @@
+
+         public static string GetSrcPath()
          {
-             string L0dir = Path.GetDirectoryName(GetTestFilePath());
-             string testDir = Path.GetDirectoryName(L0dir);
+-            string L0dir = Path.GetDirectoryName(GetTestFilePath());
+-            string testDir = Path.GetDirectoryName(L0dir);
 -            string srcDir = Path.GetDirectoryName(testDir);
-+            string srcDir = "/build/src" + Path.GetDirectoryName(testDir).Substring(2);
++            string srcDir = "../../../../..";
              ArgUtil.Directory(srcDir, nameof(srcDir));
-             Assert.Equal(Src, Path.GetFileName(srcDir));
+-            Assert.Equal(Src, Path.GetFileName(srcDir));
              return srcDir;
+         }
