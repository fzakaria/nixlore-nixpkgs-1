From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: removing pypy39 from Python documentation
Date: Tue, 07 Jan 2025 20:53:20 +0000
Message-ID: <371914.patch.98b8f0de71e2@nixpkgs.nixlore.dev>
In-Reply-To: <371914@nixpkgs.nixlore.dev>
References: <371914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371914/commits/98b8f0de71e28ba7cde354015cc03a4689d6a9c3
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/python-interpreter-table.nix | 4 +++-
 doc/languages-frameworks/python.section.md   | 3 +--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table.nix b/doc/doc-support/python-interpreter-table.nix
index f06609e363f2..39453bb0afc5 100644
--- a/doc/doc-support/python-interpreter-table.nix
+++ b/doc/doc-support/python-interpreter-table.nix
@@ -15,7 +15,9 @@ let
       - `python3Minimal` contains python packages, left behind conservatively.
       - `rustpython` lacks `pythonVersion` and `implementation`.
     */
-    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
+    ((lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null)
+    # Throw-alias after upstream discontinuation
+    && (name != "pypy39");
 
   interpreterName =
     pname:
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 24347a8e252e..8cb52ba29861 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -57,7 +57,6 @@ sets are
 * `pkgs.python313Packages`
 * `pkgs.python314Packages`
 * `pkgs.pypy27Packages`
-* `pkgs.pypy39Packages`
 * `pkgs.pypy310Packages`
 
 and the aliases
@@ -66,7 +65,7 @@ and the aliases
 * `pkgs.python3Packages` pointing to `pkgs.python312Packages`
 * `pkgs.pythonPackages` pointing to `pkgs.python2Packages`
 * `pkgs.pypy2Packages` pointing to `pkgs.pypy27Packages`
-* `pkgs.pypy3Packages` pointing to `pkgs.pypy39Packages`
+* `pkgs.pypy3Packages` pointing to `pkgs.pypy310Packages`
 * `pkgs.pypyPackages` pointing to `pkgs.pypy2Packages`
 
 
