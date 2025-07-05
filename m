From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsync: fix `checkPhase` on sandboxed Darwin
Date: Sat, 05 Jul 2025 08:12:55 +0000
Message-ID: <422649.patch.85381445cfb3@nixpkgs.nixlore.dev>
In-Reply-To: <422649@nixpkgs.nixlore.dev>
References: <422649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422649/commits/85381445cfb3ac4f6bc5ab969a1881268e23a1c0
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test scripts try to access directories which are inaccessible
outside of the sandbox (/etc and /) which causes the tests to fail [1].
Add a patch to make the test scripts use an accessible directory (the
source root) instead.

[1]: https://gist.github.com/al3xtjames/698ce795e308a18ca1fa85bd883ed661
---
 .../networking/sync/rsync/default.nix         |  6 +++
 .../sync/rsync/testsuite-use-srcdir.patch     | 41 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/networking/sync/rsync/testsuite-use-srcdir.patch

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 6d486e5040fe..828f25be8bfc 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-KSS8s6Hti1UfwQH3QLnw/gogKxFQJ2R89phQ1l/YjFI=";
   };
 
+  patches = [
+    ./testsuite-use-srcdir.patch
+  ];
+
   nativeBuildInputs = [
     updateAutotoolsGnuConfigScriptsHook
     perl
@@ -73,6 +77,8 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) rsyncd; };
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/sync/rsync/testsuite-use-srcdir.patch b/pkgs/applications/networking/sync/rsync/testsuite-use-srcdir.patch
new file mode 100644
index 000000000000..d5ee13ef540d
--- /dev/null
+++ b/pkgs/applications/networking/sync/rsync/testsuite-use-srcdir.patch
@@ -0,0 +1,41 @@
+diff --git a/testsuite/longdir.test b/testsuite/longdir.test
+index 8d66bb5f..22364dbe 100644
+--- a/testsuite/longdir.test
++++ b/testsuite/longdir.test
+@@ -15,11 +15,7 @@ longdir="$fromdir/$longname/$longname/$longname"
+ makepath "$longdir" || test_skipped "unable to create long directory"
+ touch "$longdir/1" || test_skipped "unable to create files in long directory"
+ date > "$longdir/1"
+-if [ -r /etc ]; then
+-    ls -la /etc >"$longdir/2"
+-else
+-    ls -la / >"$longdir/2"
+-fi
++ls -la "$srcdir" >"$longdir/2"
+ checkit "$RSYNC --delete -avH '$fromdir/' '$todir'" "$fromdir/" "$todir"
+ 
+ # The script would have aborted on error, so getting here means we've won.
+diff --git a/testsuite/rsync.fns b/testsuite/rsync.fns
+index 2ab97b69..ca8cc8a7 100644
+--- a/testsuite/rsync.fns
++++ b/testsuite/rsync.fns
+@@ -194,17 +194,9 @@ hands_setup() {
+     mkdir "$fromdir/dir/subdir"
+     echo some data > "$fromdir/dir/subdir/foobar.baz"
+     mkdir "$fromdir/dir/subdir/subsubdir"
+-    if [ -r /etc ]; then
+-	ls -ltr /etc > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
+-    else
+-	ls -ltr / > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
+-    fi
++    ls -ltr "$srcdir" > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
+     mkdir "$fromdir/dir/subdir/subsubdir2"
+-    if [ -r /bin ]; then
+-	ls -lt /bin > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
+-    else
+-	ls -lt / > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
+-    fi
++    ls -lt "$srcdir" > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
+ 
+ #      echo testing head:
+ #      ls -lR "$srcdir" | head -10 || echo failed
