From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openbsd.fsck: Override paths
Date: Tue, 07 Jan 2025 07:11:11 +0000
Message-ID: <371707.patch.55d65381bbda@nixpkgs.nixlore.dev>
In-Reply-To: <371707@nixpkgs.nixlore.dev>
References: <371707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371707/commits/55d65381bbda9ca9a614d86d54a836897d49a755
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix    |  4 ---
 .../bsd/openbsd/pkgs/fsck/fsck-path.patch     | 25 +++++++++++++++++++
 .../bsd/openbsd/pkgs/fsck/package.nix         |  6 +++++
 3 files changed, 31 insertions(+), 4 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
deleted file mode 100644
index c1afc90746ae..000000000000
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ mkDerivation }:
-mkDerivation {
-  path = "sbin/fsck";
-}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
new file mode 100644
index 000000000000..a49ac7ceb04c
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
@@ -0,0 +1,25 @@
+diff --git a/sbin/fsck/fsck.c b/sbin/fsck/fsck.c
+index 19e730a484f..176d614d986 100644
+--- a/sbin/fsck/fsck.c
++++ b/sbin/fsck/fsck.c
+@@ -308,18 +308,8 @@ checkfs(const char *vfstype, const char *spec, const char *mntpt, void *auxarg,
+ 			_exit(0);
+ 
+ 		/* Go find an executable. */
+-		edir = edirs;
+-		do {
+-			(void)snprintf(execname,
+-			    sizeof(execname), "%s/fsck_%s", *edir, vfstype);
+-			execv(execname, (char * const *)argv);
+-			if (errno != ENOENT) {
+-				if (spec)
+-					warn("exec %s for %s", execname, spec);
+-				else
+-					warn("exec %s", execname);
+-			}
+-		} while (*++edir != NULL);
++		(void)snprintf(execname, sizeof(execname), "fsck_%s", vfstype);
++		execvp(execname, (char * const *)argv);
+ 
+ 		if (errno == ENOENT) {
+ 			if (spec)
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
new file mode 100644
index 000000000000..c7a9e307f932
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
@@ -0,0 +1,6 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/fsck";
+
+  patches = [ ./fsck-path.patch ];
+}
