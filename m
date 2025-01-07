From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openbsd.fsck: unveil /nix/store too
Date: Tue, 07 Jan 2025 07:11:12 +0000
Message-ID: <371707.patch.52f3e97ee46c@nixpkgs.nixlore.dev>
In-Reply-To: <371707@nixpkgs.nixlore.dev>
References: <371707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371707/commits/52f3e97ee46c0cdd3511ddaa3882e764fe14c62f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/fsck/fsck-path.patch           | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
index a49ac7ceb04c..2eedb4fc6c04 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/fsck-path.patch
@@ -1,8 +1,17 @@
 diff --git a/sbin/fsck/fsck.c b/sbin/fsck/fsck.c
-index 19e730a484f..176d614d986 100644
+index 19e730a484f..cb548971abd 100644
 --- a/sbin/fsck/fsck.c
 +++ b/sbin/fsck/fsck.c
-@@ -308,18 +308,8 @@ checkfs(const char *vfstype, const char *spec, const char *mntpt, void *auxarg,
+@@ -115,6 +115,8 @@ main(int argc, char *argv[])
+ 		err(1, "unveil %s", _PATH_FSTAB);
+ 	if (unveil("/sbin", "x") == -1)
+ 		err(1, "unveil /sbin");
++	if (unveil("/nix/store", "rx") == -1)
++		err(1, "unveil /nix/store");
+ 	if (pledge("stdio rpath wpath disklabel proc exec", NULL) == -1)
+ 		err(1, "pledge");
+ 
+@@ -308,18 +310,8 @@ checkfs(const char *vfstype, const char *spec, const char *mntpt, void *auxarg,
  			_exit(0);
  
  		/* Go find an executable. */
