From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/stdenv/multiple-output: document `$outputInclude`
Date: Sun, 25 May 2025 12:27:28 +0000
Message-ID: <410779.patch.d36a1ed806c4@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779/commits/d36a1ed806c4e819526512f547782bc85beb7969
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json                    | 3 +++
 doc/stdenv/multiple-output.chapter.md | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 1bcf2a8bf52c..2040ca0b4b89 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1320,6 +1320,9 @@
   "outputlib": [
     "index.html#outputlib"
   ],
+  "outputinclude": [
+    "index.html#outputinclude"
+  ],
   "outputdoc": [
     "index.html#outputdoc"
   ],
diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
index 9140f5a952b7..a43dbc296877 100644
--- a/doc/stdenv/multiple-output.chapter.md
+++ b/doc/stdenv/multiple-output.chapter.md
@@ -60,7 +60,7 @@ The support code currently recognizes some particular kinds of outputs and eithe
 
 #### `$outputDev` {#outputdev}
 
-is for development-only files. These include C(++) headers (`include/`), pkg-config (`lib/pkgconfig/`), cmake (`lib/cmake/`) and aclocal files (`share/aclocal/`). They go to `dev` or `out` by default.
+is for development-only files. These include C(++) headers (`include/`, unless [`$outputInclude`](#outputinclude) is set), pkg-config (`lib/pkgconfig/`), cmake (`lib/cmake/`) and aclocal files (`share/aclocal/`). They go to `dev` or `out` by default.
 
 #### `$outputBin` {#outputbin}
 
@@ -70,6 +70,10 @@ is meant for user-facing binaries, typically residing in `bin/`. They go to `bin
 
 is meant for libraries, typically residing in `lib/` and `libexec/`. They go to `lib` or `out` by default.
 
+#### `$outputInclude` {#outputinclude}
+
+is for development-only files that go in `include/`. Defaults to [`$outputDev`](#outputdev).
+
 #### `$outputDoc` {#outputdoc}
 
 is for user documentation, typically residing in `share/doc/`. It goes to `doc` or `out` by default.
