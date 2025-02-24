From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.btrfsutil: fix build
Date: Mon, 24 Feb 2025 12:24:54 +0000
Message-ID: <384585.c2678267636@nixpkgs.nixlore.dev>
In-Reply-To: <384585@nixpkgs.nixlore.dev>
References: <384585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384585#issuecomment-2678267636
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think patching the file is in this case more appropriate than running the autoconf `./configure` script.
> 
> Are there any problems stopping you from running the autoconf script, by e.g. adding `autoreconfHook`?

This is the other solution that worked for me:
```diff
--- a/pkgs/development/python-modules/btrfsutil/default.nix
+++ b/pkgs/development/python-modules/btrfsutil/default.nix
@@ -2,15 +2,36 @@
   lib,
   buildPythonPackage,
   btrfs-progs,
+  autoreconfHook,
+  pkg-config,
+  e2fsprogs,
+  libuuid,
+  zlib,
 }:
 buildPythonPackage {
   pname = "btrfsutil";
   inherit (btrfs-progs) version src;
   format = "setuptools";

-  buildInputs = [ btrfs-progs ];
+  buildInputs = [
+    btrfs-progs
+    e2fsprogs
+    libuuid
+    zlib
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];

-  preConfigure = ''
+  configureFlags = [
+    "--disable-documentation"
+    "--disable-zstd"
+    "--disable-lzo"
+    "--disable-libudev"
+  ];
+
+  preBuild = ''
     cd libbtrfsutil/python
   '';
```
I think its not worth it just to replace a value with the version. (This also increases the build time)
