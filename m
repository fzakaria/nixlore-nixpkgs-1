From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: remove references to dev outputs
Date: Mon, 25 Mar 2024 19:50:02 +0000
Message-ID: <298685.c2018788719@nixpkgs.nixlore.dev>
In-Reply-To: <298685@nixpkgs.nixlore.dev>
References: <298685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298685#issuecomment-2018788719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the difference between that and `remove-references-to`?

nuke-references just removes all, while remove-references-to takes a specific list.



> Perhaps this is something that can be discussed with upstream, like [this patch](https://github.com/scipy/scipy/commit/dd50ac9d98dbb70625333a23e3a90e493228e3be.patch) that wasn't accepted upstream.

I think this is somehow related to the build system, numpy has the same file with similar content.

The pyc file is just the compiled bytecode from python. We compile with -OO but the test run I think with only -O and our hook is not cleaning that up somehow.

```diff
--- result-before/lib/python3.11/site-packages/scipy/__config__.py
+++ result-after/lib/python3.11/site-packages/scipy/__config__.py
@@ -55,15 +55,15 @@
                 "version": "13.2.0",
                 "commands": "gfortran",
                 "args": "",
                 "linker args": "",
             },
             "pythran": {
                 "version": "0.15.0",
-                "include directory": r"/nix/store/5ia6f6sfzqg4831sqa548hxqz3x7ryc4-python3.11-pythran-0.15.0/lib/python3.11/site-packages/pythran"
+                "include directory": r"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3.11-pythran-0.15.0/lib/python3.11/site-packages/pythran"
             },
         },
         "Machine Information": {
             "host": {
                 "cpu": "x86_64",
                 "family": "x86_64",
                 "endian": "little",
@@ -82,35 +82,35 @@
                 "name": "blas",
                 "found": bool("True".lower().replace('false', '')),
                 "version": "3",
                 "detection method": "pkgconfig",
                 "include directory": r"unknown",
                 "lib directory": r"unknown",
                 "openblas configuration": "unknown",
-                "pc file directory": r"/nix/store/217gkl46213hrszin5mx2ga6aifmp96h-blas-3-dev/lib/pkgconfig",
+                "pc file directory": r"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-blas-3-dev/lib/pkgconfig",
             },
             "lapack": {
                 "name": "lapack",
                 "found": bool("True".lower().replace('false', '')),
                 "version": "3",
                 "detection method": "pkgconfig",
                 "include directory": r"unknown",
                 "lib directory": r"unknown",
                 "openblas configuration": "unknown",
-                "pc file directory": r"/nix/store/jg131f5mbra6aps97j0if05m9ml2008l-lapack-3-dev/lib/pkgconfig",
+                "pc file directory": r"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lapack-3-dev/lib/pkgconfig",
             },
             "pybind11": {
                 "name": "pybind11",
                 "version": "2.11.1",
                 "detection method": "pkgconfig",
-                "include directory": r"/nix/store/qiwimi4yv292pny7fgdqi4mrxr0ylxb0-python3.11-pybind11-2.11.1/include",
+                "include directory": r"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3.11-pybind11-2.11.1/include",
             },
         },
         "Python Information": {
-            "path": r"/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3.11",
+            "path": r"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.11.8/bin/python3.11",
             "version": "3.11",
         },
     }
 )
 
 
 def _check_pyyaml():

```
