From: "3pleX-dev" <afuadajoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sip: Fixed non-deterministic timestamps in wheel files
Date: Wed, 09 Apr 2025 11:09:43 +0000
Message-ID: <397335.patch.654bdbffb39a@nixpkgs.nixlore.dev>
In-Reply-To: <397335@nixpkgs.nixlore.dev>
References: <397335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397335/commits/654bdbffb39aac48985e5ec75326a1e4d59154f3
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sip/default.nix            |  5 ++++
 .../python-modules/sip/sip-builder.patch      | 28 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/sip/sip-builder.patch

diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 7f544f6c1531..58c80823fac7 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-eQS+UZDXh5lSVjt4o68OWPon2VJa9/U/k+rHqDtDPns=";
   };
 
+  patches = [
+    # Make wheel file generation deterministic https://github.com/NixOS/nixpkgs/issues/383885
+    ./sip-builder.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
diff --git a/pkgs/development/python-modules/sip/sip-builder.patch b/pkgs/development/python-modules/sip/sip-builder.patch
new file mode 100644
index 000000000000..2a7e1a5753d7
--- /dev/null
+++ b/pkgs/development/python-modules/sip/sip-builder.patch
@@ -0,0 +1,28 @@
+--- a/sipbuild/builder.py	2025-04-21 12:19:34
++++ b/sipbuild/builder.py	2025-04-21 12:27:09
+@@ -177,16 +177,23 @@
+         saved_cwd = os.getcwd()
+         os.chdir(wheel_build_dir)
+ 
+-        from zipfile import ZipFile, ZIP_DEFLATED
++        from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
++        import time
+ 
++        epoch = int(os.environ.get('SOURCE_DATE_EPOCH', '946684800'))
++        zip_timestamp = time.gmtime(epoch)[:6]
++
+         with ZipFile(wheel_path, 'w', compression=ZIP_DEFLATED) as zf:
+             for dirpath, _, filenames in os.walk('.'):
+                 for filename in filenames:
+                     # This will result in a name with no leading '.'.
+                     name = os.path.relpath(os.path.join(dirpath, filename))
+ 
+-                    zf.write(name)
++                    zi = ZipInfo(name, zip_timestamp)
+ 
++                    with open(name, 'rb') as f:
++                        zf.writestr(zi, f.read())
++
+         os.chdir(saved_cwd)
+ 
+         return wheel_file
