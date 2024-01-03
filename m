From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.filebrowser-safe: rename from filebrowser_safe
Date: Wed, 03 Jan 2024 20:47:41 +0000
Message-ID: <278565.patch.32da2734134d@nixpkgs.nixlore.dev>
In-Reply-To: <278565@nixpkgs.nixlore.dev>
References: <278565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278565/commits/32da2734134d0c63ccc76076854ca244619fe029
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filebrowser-safe/default.nix              | 42 +++++++++++++++++++
 .../filebrowser_safe/default.nix              | 42 -------------------
 .../python-modules/mezzanine/default.nix      |  5 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 46 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/python-modules/filebrowser-safe/default.nix
 delete mode 100644 pkgs/development/python-modules/filebrowser_safe/default.nix

diff --git a/pkgs/development/python-modules/filebrowser-safe/default.nix b/pkgs/development/python-modules/filebrowser-safe/default.nix
new file mode 100644
index 000000000000..ab6840c832bf
--- /dev/null
+++ b/pkgs/development/python-modules/filebrowser-safe/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "filebrowser-safe";
+  version = "1.1.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    pname = "filebrowser_safe";
+    inherit version;
+    sha256 = "499c5dbd9e112dfc436cae7713b2fb664a59015021f6c9d131e3b7980aeb5c94";
+  };
+
+  buildInputs = [
+    django
+  ];
+
+  # There is no test embedded
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A snapshot of django-filebrowser for the Mezzanine CMS";
+    longDescription = ''
+      filebrowser-safe was created to provide a snapshot of the
+      FileBrowser asset manager for Django, to be referenced as a
+      dependency for the Mezzanine CMS for Django.
+    '';
+    homepage = "https://github.com/stephenmcd/filebrowser-safe";
+    downloadPage = "https://pypi.python.org/pypi/filebrowser_safe/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ prikhi ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/development/python-modules/filebrowser_safe/default.nix b/pkgs/development/python-modules/filebrowser_safe/default.nix
deleted file mode 100644
index 28798dd838e3..000000000000
--- a/pkgs/development/python-modules/filebrowser_safe/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "filebrowser-safe";
-  version = "1.1.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    pname = "filebrowser_safe";
-    inherit version;
-    sha256 = "499c5dbd9e112dfc436cae7713b2fb664a59015021f6c9d131e3b7980aeb5c94";
-  };
-
-  buildInputs = [
-    django
-  ];
-
-  # There is no test embedded
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A snapshot of django-filebrowser for the Mezzanine CMS";
-    longDescription = ''
-      filebrowser_safe was created to provide a snapshot of the
-      FileBrowser asset manager for Django, to be referenced as a
-      dependency for the Mezzanine CMS for Django.
-    '';
-    homepage = "https://github.com/stephenmcd/filebrowser-safe";
-    downloadPage = "https://pypi.python.org/pypi/filebrowser_safe/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ prikhi ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/development/python-modules/mezzanine/default.nix b/pkgs/development/python-modules/mezzanine/default.nix
index 0b210e18d6d9..0f13239756d9 100644
--- a/pkgs/development/python-modules/mezzanine/default.nix
+++ b/pkgs/development/python-modules/mezzanine/default.nix
@@ -6,7 +6,7 @@
 , django
 , django-contrib-comments
 , fetchPypi
-, filebrowser_safe
+, filebrowser-safe
 , future
 , grappelli-safe
 , isPyPy
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     chardet
     django
     django-contrib-comments
-    filebrowser_safe
+    filebrowser-safe
     future
     grappelli-safe
     pillow
@@ -88,4 +88,3 @@ buildPythonPackage rec {
     platforms = platforms.unix;
   };
 }
-
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e816cfe2a9a7..089b12ffe33d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -142,6 +142,7 @@ mapAliases ({
   fake_factory = throw "fake_factory has been removed because it is unused and deprecated by upstream since 2016."; # added 2022-05-30
   faulthandler = throw "faulthandler is built into ${python.executable}"; # added 2021-07-12
   inherit (super.pkgs) fetchPypi; # added 2023-05-25
+  filebrowser_safe = filebrowser-safe; # added 2024-01-03
   filemagic = throw "inactive since 2014, so use python-magic instead"; # added 2022-11-19
   flaskbabel = flask-babel; # added 2023-01-19
   flask_assets = flask-assets; # added 2023-08-23
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27cf855a52d5..98c365eda962 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3974,7 +3974,7 @@ self: super: with self; {
 
   file-read-backwards = callPackage ../development/python-modules/file-read-backwards { };
 
-  filebrowser_safe = callPackage ../development/python-modules/filebrowser_safe { };
+  filebrowser-safe = callPackage ../development/python-modules/filebrowser-safe { };
 
   filebytes = callPackage ../development/python-modules/filebytes { };
 
