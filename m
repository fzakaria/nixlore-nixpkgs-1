From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnucash: Move python lib patch to a separate file
Date: Tue, 04 Mar 2025 21:08:26 +0000
Message-ID: <387100.patch.f32ae9bf8c94@nixpkgs.nixlore.dev>
In-Reply-To: <387100@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100/commits/f32ae9bf8c9414351ef2960a407128311dd9cec7
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/0005-python-env.patch | 10 ++++++++++
 pkgs/by-name/gn/gnucash/package.nix           | 17 ++++++-----------
 2 files changed, 16 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnucash/0005-python-env.patch

diff --git a/pkgs/by-name/gn/gnucash/0005-python-env.patch b/pkgs/by-name/gn/gnucash/0005-python-env.patch
new file mode 100644
index 000000000000..7d04d0750c07
--- /dev/null
+++ b/pkgs/by-name/gn/gnucash/0005-python-env.patch
@@ -0,0 +1,10 @@
+--- a/bindings/python/__init__.py
++++ b/bindings/python/__init__.py
+@@ -1,3 +1,7 @@
++import os
++os.environ['GNC_DBD_DIR'] = '@gnc_dbd_dir@'
++os.environ['GSETTINGS_SCHEMA_DIR'] = '@gsettings_schema_dir@'
++
+ # import all the symbols from gnucash_core, so basic gnucash stuff can be
+ # loaded with:
+ # >>> from gnucash import thingy
diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index ab5632cf143b..f652549a95df 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -26,6 +26,7 @@
   webkitgtk_4_0,
   wrapGAppsHook3,
   python3,
+  replaceVars,
 }:
 
 stdenv.mkDerivation rec {
@@ -86,20 +87,14 @@ stdenv.mkDerivation rec {
     ./0003-remove-valgrind.patch
     # this patch makes gnucash exec the Finance::Quote wrapper directly
     ./0004-exec-fq-wrapper.patch
+    # this patch adds in env vars to the Python lib that makes it able to find required resource files
+    ./0005-python-env.patch
   ];
 
   postPatch = ''
-    patch -p0 <<END_PATCH
-      +++ bindings/python/__init__.py
-      @@ -1,3 +1,7 @@
-      +import os
-      +os.environ['GNC_DBD_DIR'] = '${libdbiDrivers}/lib/dbd'
-      +os.environ['GSETTINGS_SCHEMA_DIR'] = '${glib.makeSchemaPath "$out" "gnucash-${version}"}'
-      +
-       # import all the symbols from gnucash_core, so basic gnucash stuff can be
-       # loaded with:
-       # >>> from gnucash import thingy
-        END_PATCH
+    substituteInPlace bindings/python/__init__.py \
+      --subst-var-by gnc_dbd_dir "${libdbiDrivers}/lib/dbd" \
+      --subst-var-by gsettings_schema_dir ${glib.makeSchemaPath "$out" "gnucash-${version}"};
   '';
 
   # this needs to be an environment variable and not a cmake flag to suppress
