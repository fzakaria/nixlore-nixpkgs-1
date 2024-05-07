From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lisp-modules: remove pkgs/development/lisp-modules-new-obsolete
Date: Tue, 07 May 2024 01:42:58 +0000
Message-ID: <309696.patch.4acef81a3f87@nixpkgs.nixlore.dev>
In-Reply-To: <309696@nixpkgs.nixlore.dev>
References: <309696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309696/commits/4acef81a3f8740baaddf283ef039765aa4dd7b97
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules-new-obsolete/.gitattributes  |     1 -
 .../lisp-modules-new-obsolete/.gitignore      |     3 -
 .../lisp-modules-new-obsolete/doc/api.md      |   197 -
 .../lisp-modules-new-obsolete/doc/nix-cl.md   |    98 -
 .../doc/quicklisp.md                          |    54 -
 .../lisp-modules-new-obsolete/doc/quirks.md   |     5 -
 .../examples/abcl-package-set.nix             |    24 -
 .../examples/abcl-with-packages.nix           |    23 -
 .../examples/bordeaux-threads.nix             |    43 -
 .../examples/sbcl-with-bt.nix                 |    31 -
 .../lisp-modules-new-obsolete/import/api.lisp |    18 -
 .../import/database/sqlite.lisp               |   162 -
 .../lisp-modules-new-obsolete/import/init.sql |    41 -
 .../import/main.lisp                          |    40 -
 .../lisp-modules-new-obsolete/import/nix.lisp |    81 -
 .../import/org.lispbuilds.nix.asd             |    24 -
 .../import/repository/quicklisp.lisp          |   199 -
 .../import/util.lisp                          |    16 -
 .../lisp-modules-new-obsolete/imported.nix    | 72088 ----------------
 .../lisp-packages.nix                         |   418 -
 .../old-make-wrapper.sh                       |   155 -
 .../lisp-modules-new-obsolete/packages.nix    |   336 -
 .../patches/cffi-libffi-darwin-ffi-h.patch    |    14 -
 .../cl-freetype2-fix-grovel-includes.patch    |    16 -
 .../cl-liballegro-nuklear-missing-dll.patch   |    17 -
 ....glucose-binary-from-PATH-if-present.patch |    27 -
 .../magicl-dont-build-fortran-twice.patch     |    21 -
 .../patches/swank-pure-paths.patch            |    28 -
 .../lisp-modules-new-obsolete/ql-import.lisp  |     6 -
 .../lisp-modules-new-obsolete/ql.nix          |   239 -
 .../lisp-modules-new-obsolete/readme.md       |    34 -
 .../lisp-modules-new-obsolete/shell.nix       |     7 -
 .../test/lispPackagesToTest.txt               |   395 -
 .../lisp-modules-new-obsolete/test/test.lisp  |    94 -
 34 files changed, 74955 deletions(-)
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/.gitattributes
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/.gitignore
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/doc/api.md
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/doc/nix-cl.md
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/doc/quicklisp.md
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/doc/quirks.md
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/examples/abcl-package-set.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/examples/abcl-with-packages.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/examples/bordeaux-threads.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/examples/sbcl-with-bt.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/api.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/database/sqlite.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/init.sql
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/main.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/nix.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/org.lispbuilds.nix.asd
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/repository/quicklisp.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/import/util.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/imported.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/lisp-packages.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/old-make-wrapper.sh
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/packages.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/cffi-libffi-darwin-ffi-h.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/cl-freetype2-fix-grovel-includes.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/cl-liballegro-nuklear-missing-dll.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/cl-sat.glucose-binary-from-PATH-if-present.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/magicl-dont-build-fortran-twice.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/patches/swank-pure-paths.patch
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/ql-import.lisp
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/ql.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/readme.md
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/shell.nix
 delete mode 100644 pkgs/development/lisp-modules-new-obsolete/test/lispPackagesToTest.txt
 delete mode 100755 pkgs/development/lisp-modules-new-obsolete/test/test.lisp

[nixlore: this patch is 3015293 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules-new-obsolete/.gitattributes b/pkgs/development/lisp-modules-new-obsolete/.gitattributes
diff --git a/pkgs/development/lisp-modules-new-obsolete/.gitignore b/pkgs/development/lisp-modules-new-obsolete/.gitignore
diff --git a/pkgs/development/lisp-modules-new-obsolete/doc/api.md b/pkgs/development/lisp-modules-new-obsolete/doc/api.md
diff --git a/pkgs/development/lisp-modules-new-obsolete/doc/nix-cl.md b/pkgs/development/lisp-modules-new-obsolete/doc/nix-cl.md
diff --git a/pkgs/development/lisp-modules-new-obsolete/doc/quicklisp.md b/pkgs/development/lisp-modules-new-obsolete/doc/quicklisp.md
diff --git a/pkgs/development/lisp-modules-new-obsolete/doc/quirks.md b/pkgs/development/lisp-modules-new-obsolete/doc/quirks.md
diff --git a/pkgs/development/lisp-modules-new-obsolete/examples/abcl-package-set.nix b/pkgs/development/lisp-modules-new-obsolete/examples/abcl-package-set.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/examples/abcl-with-packages.nix b/pkgs/development/lisp-modules-new-obsolete/examples/abcl-with-packages.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/examples/bordeaux-threads.nix b/pkgs/development/lisp-modules-new-obsolete/examples/bordeaux-threads.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/examples/sbcl-with-bt.nix b/pkgs/development/lisp-modules-new-obsolete/examples/sbcl-with-bt.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/api.lisp b/pkgs/development/lisp-modules-new-obsolete/import/api.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/database/sqlite.lisp b/pkgs/development/lisp-modules-new-obsolete/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/init.sql b/pkgs/development/lisp-modules-new-obsolete/import/init.sql
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/main.lisp b/pkgs/development/lisp-modules-new-obsolete/import/main.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/nix.lisp b/pkgs/development/lisp-modules-new-obsolete/import/nix.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/org.lispbuilds.nix.asd b/pkgs/development/lisp-modules-new-obsolete/import/org.lispbuilds.nix.asd
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/repository/quicklisp.lisp b/pkgs/development/lisp-modules-new-obsolete/import/repository/quicklisp.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/import/util.lisp b/pkgs/development/lisp-modules-new-obsolete/import/util.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/imported.nix b/pkgs/development/lisp-modules-new-obsolete/imported.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/lisp-packages.nix b/pkgs/development/lisp-modules-new-obsolete/lisp-packages.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/old-make-wrapper.sh b/pkgs/development/lisp-modules-new-obsolete/old-make-wrapper.sh
diff --git a/pkgs/development/lisp-modules-new-obsolete/packages.nix b/pkgs/development/lisp-modules-new-obsolete/packages.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/cffi-libffi-darwin-ffi-h.patch b/pkgs/development/lisp-modules-new-obsolete/patches/cffi-libffi-darwin-ffi-h.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/cl-freetype2-fix-grovel-includes.patch b/pkgs/development/lisp-modules-new-obsolete/patches/cl-freetype2-fix-grovel-includes.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/cl-liballegro-nuklear-missing-dll.patch b/pkgs/development/lisp-modules-new-obsolete/patches/cl-liballegro-nuklear-missing-dll.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/cl-sat.glucose-binary-from-PATH-if-present.patch b/pkgs/development/lisp-modules-new-obsolete/patches/cl-sat.glucose-binary-from-PATH-if-present.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/magicl-dont-build-fortran-twice.patch b/pkgs/development/lisp-modules-new-obsolete/patches/magicl-dont-build-fortran-twice.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/patches/swank-pure-paths.patch b/pkgs/development/lisp-modules-new-obsolete/patches/swank-pure-paths.patch
diff --git a/pkgs/development/lisp-modules-new-obsolete/ql-import.lisp b/pkgs/development/lisp-modules-new-obsolete/ql-import.lisp
diff --git a/pkgs/development/lisp-modules-new-obsolete/ql.nix b/pkgs/development/lisp-modules-new-obsolete/ql.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/readme.md b/pkgs/development/lisp-modules-new-obsolete/readme.md
diff --git a/pkgs/development/lisp-modules-new-obsolete/shell.nix b/pkgs/development/lisp-modules-new-obsolete/shell.nix
diff --git a/pkgs/development/lisp-modules-new-obsolete/test/lispPackagesToTest.txt b/pkgs/development/lisp-modules-new-obsolete/test/lispPackagesToTest.txt
diff --git a/pkgs/development/lisp-modules-new-obsolete/test/test.lisp b/pkgs/development/lisp-modules-new-obsolete/test/test.lisp

The whole patch: https://github.com/NixOS/nixpkgs/commit/4acef81a3f8740baaddf283ef039765aa4dd7b97.patch
