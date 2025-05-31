From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja_1_11: fix build with Python 3.13
Date: Sat, 31 May 2025 15:03:34 +0000
Message-ID: <412687.patch.e82be51d8ccc@nixpkgs.nixlore.dev>
In-Reply-To: <412687@nixpkgs.nixlore.dev>
References: <412687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412687/commits/e82be51d8ccc20305e867212f252a6923e9f621a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.13 removed the "pipes" module, which Ninja used through v1.12.0.
---
 pkgs/by-name/ni/ninja/no-pipes.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/ni/ninja/package.nix    |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ni/ninja/no-pipes.patch

diff --git a/pkgs/by-name/ni/ninja/no-pipes.patch b/pkgs/by-name/ni/ninja/no-pipes.patch
new file mode 100644
index 000000000000..bfd35ed9bb61
--- /dev/null
+++ b/pkgs/by-name/ni/ninja/no-pipes.patch
@@ -0,0 +1,22 @@
+diff --git a/configure.py b/configure.py
+index 4390434..c80a43b 100755
+--- a/configure.py
++++ b/configure.py
+@@ -23,7 +23,7 @@ from __future__ import print_function
+ 
+ from optparse import OptionParser
+ import os
+-import pipes
++import shlex
+ import string
+ import subprocess
+ import sys
+@@ -264,7 +264,7 @@ n.variable('configure_args', ' '.join(configure_args))
+ env_keys = set(['CXX', 'AR', 'CFLAGS', 'CXXFLAGS', 'LDFLAGS'])
+ configure_env = dict((k, os.environ[k]) for k in os.environ if k in env_keys)
+ if configure_env:
+-    config_str = ' '.join([k + '=' + pipes.quote(configure_env[k])
++    config_str = ' '.join([k + '=' + shlex.quote(configure_env[k])
+                            for k in configure_env])
+     n.variable('configure_env', config_str + '$ ')
+ n.newline()
diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index fe89a9c1e670..ba3e53dad819 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
       libxslt.bin
     ];
 
+  patches = lib.optional (ninjaRelease == "1.11") ./no-pipes.patch;
+
   postPatch = ''
     # write rebuild args to file after bootstrap
     substituteInPlace configure.py --replace "subprocess.check_call(rebuild_args)" "open('rebuild_args','w').write(rebuild_args[0])"
