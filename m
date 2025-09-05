From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Fri, 05 Sep 2025 12:18:44 +0000
Message-ID: <403127.c3258154442@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-3258154442
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm re-building this again with `nixpkgs-review`, but it will take a while. It should post the results when done.

I manually compared the two tarballs, from GitHub vs. from PyPI, and there are only cosmetic differences:

- README.rst is flattened in the PyPI tarball (symlink in the GitHub one).
- PKG-INFO and egg-info present in PyPI source but not in GitHub source.

I think the two variants should effectively result in the same Python module, so whatever is broken now is either unrelated, or is in some arcane way depending on egg-info files or such.

Here's the full diff:

```patch
--- github.tree 2025-09-05 14:14:44.205507890 +0200
+++ pypi.tree   2025-09-05 14:14:48.266300143 +0200
@@ -1,4 +1,4 @@
-github
+pypi
 └── tenacity-9.1.2
     ├── doc
     │   └── source
@@ -7,8 +7,9 @@
     │       ├── conf.py
     │       └── index.rst
     ├── LICENSE
+    ├── PKG-INFO
     ├── pyproject.toml
-    ├── README.rst -> doc/source/index.rst
+    ├── README.rst
     ├── releasenotes
     │   └── notes
     │       ├── add-async-actions-b249c527d99723bb.yaml
@@ -69,6 +70,12 @@
     │   ├── tornadoweb.py
     │   ├── _utils.py
     │   └── wait.py
+    ├── tenacity.egg-info
+    │   ├── dependency_links.txt
+    │   ├── PKG-INFO
+    │   ├── requires.txt
+    │   ├── SOURCES.txt
+    │   └── top_level.txt
     ├── tests
     │   ├── __init__.py
     │   ├── test_after.py
@@ -79,4 +86,4 @@
     │   └── test_utils.py
     └── tox.ini
 
-9 directories, 71 files
+10 directories, 77 files
```
