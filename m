From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pip: only build docs on non-broken sphinx & sphinx-issues
Date: Sat, 10 May 2025 04:03:19 +0000
Message-ID: <405776.patch.51d564d223cb@nixpkgs.nixlore.dev>
In-Reply-To: <405776@nixpkgs.nixlore.dev>
References: <405776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405776/commits/51d564d223cb3eedd2e71c075bbabfed847a7ee9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pip/default.nix            | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index fb3cce10c235..0eb3af80fadc 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -47,24 +48,28 @@ let
       find -type f -name '*.exe' -delete
     '';
 
-    nativeBuildInputs = [
-      installShellFiles
-      setuptools
-      wheel
-
-      # docs
-      sphinx
-      sphinx-issues
-    ];
+    nativeBuildInputs =
+      [
+        installShellFiles
+        setuptools
+        wheel
+      ]
+      ++ lib.optionals (enableDocs) [
+        # docs
+        sphinx
+        sphinx-issues
+      ];
+
+    # Ensure both sphinx and sphinx-issues are not broken
+    enableDocs = !(sphinx.meta.broken || sphinx-issues.meta.broken);
 
     outputs = [
       "out"
-      "man"
-    ];
+    ] ++ lib.optional (enableDocs) "man";
 
     # pip uses a custom sphinx extension and unusual conf.py location, mimic the internal build rather than attempting
     # to fit sphinxHook see https://github.com/pypa/pip/blob/0778c1c153da7da457b56df55fb77cbba08dfb0c/noxfile.py#L129-L148
-    postBuild = ''
+    postBuild = lib.optionalString (enableDocs) ''
       cd docs
 
       # remove references to sphinx extentions only required for html doc generation
