From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.zope-event: rename from zope_event
Date: Thu, 07 Dec 2023 20:57:04 +0000
Message-ID: <272760.patch.f305bcdf0c13@nixpkgs.nixlore.dev>
In-Reply-To: <272760@nixpkgs.nixlore.dev>
References: <272760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272760/commits/f305bcdf0c13d23c4d17386462655ec17a72f760
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gevent/default.nix         |  4 +--
 .../python-modules/zope-component/default.nix |  4 +--
 .../python-modules/zope-event/default.nix     | 36 +++++++++++++++++++
 .../zope-lifecycleevent/default.nix           |  9 +++--
 .../python-modules/zope_event/default.nix     | 36 -------------------
 .../python-modules/zope_interface/default.nix |  4 +--
 .../python-modules/zope_schema/default.nix    |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 9 files changed, 52 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/zope-event/default.nix
 delete mode 100644 pkgs/development/python-modules/zope_event/default.nix

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index e7e6dc51d995..3607d4861126 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -10,7 +10,7 @@
 , importlib-metadata
 , setuptools
 , wheel
-, zope_event
+, zope-event
 , zope_interface
 , pythonOlder
 }:
@@ -50,7 +50,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     importlib-metadata
-    zope_event
+    zope-event
     zope_interface
   ] ++ lib.optionals (!isPyPy) [
     greenlet
diff --git a/pkgs/development/python-modules/zope-component/default.nix b/pkgs/development/python-modules/zope-component/default.nix
index 38dfe1a5c1ef..95cfb38e7dd4 100644
--- a/pkgs/development/python-modules/zope-component/default.nix
+++ b/pkgs/development/python-modules/zope-component/default.nix
@@ -5,7 +5,7 @@
 , zope-configuration
 , zope-deferredimport
 , zope-deprecation
-, zope_event
+, zope-event
 , zope-hookable
 , zope-i18nmessageid
 , zope_interface
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     zope-configuration
     zope-deferredimport
     zope-deprecation
-    zope_event
+    zope-event
     zope-hookable
     zope-i18nmessageid
     zope_interface
diff --git a/pkgs/development/python-modules/zope-event/default.nix b/pkgs/development/python-modules/zope-event/default.nix
new file mode 100644
index 000000000000..b8e40f128047
--- /dev/null
+++ b/pkgs/development/python-modules/zope-event/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "zope-event";
+  version = "5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "zope.event";
+    inherit version;
+    hash = "sha256-usRA2NmJG0Bo4rWixeLJdlqd92KUS9ppVflrubkeZ80=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "zope.event"
+  ];
+
+  meta = with lib; {
+    description = "An event publishing system";
+    homepage = "https://github.com/zopefoundation/zope.event";
+    changelog = "https://github.com/zopefoundation/zope.event/blob/${version}/CHANGES.rst";
+    license = licenses.zpl20;
+    maintainers = with maintainers; [ goibhniu ];
+  };
+}
diff --git a/pkgs/development/python-modules/zope-lifecycleevent/default.nix b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
index fc6b0005ffac..3e52cf272cf7 100644
--- a/pkgs/development/python-modules/zope-lifecycleevent/default.nix
+++ b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pythonOlder
 , setuptools
-, zope_event
+, zope-event
 , zope_interface
 }:
 
@@ -24,7 +24,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  propagatedBuildInputs = [ zope_event zope_interface ];
+  propagatedBuildInputs = [
+    zope-event
+    zope_interface
+  ];
 
   # namespace colides with local directory
   doCheck = false;
@@ -35,8 +38,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://github.com/zopefoundation/zope.lifecycleevent";
     description = "Object life-cycle events";
+    homepage = "https://github.com/zopefoundation/zope.lifecycleevent";
     changelog = "https://github.com/zopefoundation/zope.lifecycleevent/blob/${version}/CHANGES.rst";
     license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
diff --git a/pkgs/development/python-modules/zope_event/default.nix b/pkgs/development/python-modules/zope_event/default.nix
deleted file mode 100644
index b8e40f128047..000000000000
--- a/pkgs/development/python-modules/zope_event/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, setuptools
-}:
-
-buildPythonPackage rec {
-  pname = "zope-event";
-  version = "5.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "zope.event";
-    inherit version;
-    hash = "sha256-usRA2NmJG0Bo4rWixeLJdlqd92KUS9ppVflrubkeZ80=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "zope.event"
-  ];
-
-  meta = with lib; {
-    description = "An event publishing system";
-    homepage = "https://github.com/zopefoundation/zope.event";
-    changelog = "https://github.com/zopefoundation/zope.event/blob/${version}/CHANGES.rst";
-    license = licenses.zpl20;
-    maintainers = with maintainers; [ goibhniu ];
-  };
-}
diff --git a/pkgs/development/python-modules/zope_interface/default.nix b/pkgs/development/python-modules/zope_interface/default.nix
index b076599bc90f..2892db2ae48b 100644
--- a/pkgs/development/python-modules/zope_interface/default.nix
+++ b/pkgs/development/python-modules/zope_interface/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pythonOlder
 , setuptools
-, zope_event
+, zope-event
 }:
 
 buildPythonPackage rec {
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    zope_event
+    zope-event
   ];
 
   # Circular dependency
diff --git a/pkgs/development/python-modules/zope_schema/default.nix b/pkgs/development/python-modules/zope_schema/default.nix
index 216338ab5901..983bd3c288ad 100644
--- a/pkgs/development/python-modules/zope_schema/default.nix
+++ b/pkgs/development/python-modules/zope_schema/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pythonOlder
 , setuptools
-, zope_event
+, zope-event
 , zope_interface
 , zope_location
 , zope-testing
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    zope_event
+    zope-event
     zope_interface
     zope_location
     zope-testing
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c2bd5f390409..0a5adc20a372 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -473,6 +473,7 @@ mapAliases ({
   zope_contenttype = zope-contenttype; # added 2023-10-11
   zope_deprecation = zope-deprecation; # added 2023-10-07
   zope_dottedname = zope-dottedname; # added 2023-11-12
+  zope_event = zope-event; # added 2023-12-07
   zope_i18nmessageid = zope-i18nmessageid; # added 2023-07-29
   zope_lifecycleevent = zope-lifecycleevent; # added 2023-10-11
   zope_proxy = zope-proxy; # added 2023-10-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ace4959843c..116c59a087c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16299,7 +16299,7 @@ self: super: with self; {
 
   zope-dottedname = callPackage ../development/python-modules/zope-dottedname { };
 
-  zope_event = callPackage ../development/python-modules/zope_event { };
+  zope-event = callPackage ../development/python-modules/zope-event { };
 
   zope_exceptions = callPackage ../development/python-modules/zope_exceptions { };
 
