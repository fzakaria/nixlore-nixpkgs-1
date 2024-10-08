From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.plover: allow for plugins
Date: Tue, 08 Oct 2024 21:32:33 +0000
Message-ID: <347354.patch.cb217abbbf1b@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354/commits/cb217abbbf1b749db1cdb13644c97332e97de140
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plover/default.nix         | 79 +++++++++++++------
 1 file changed, 55 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/plover/default.nix b/pkgs/development/python-modules/plover/default.nix
index 2b0ad949724a..04993476eda9 100644
--- a/pkgs/development/python-modules/plover/default.nix
+++ b/pkgs/development/python-modules/plover/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   wmctrl,
+  python3Packages,
   buildPythonPackage,
   pytest,
   mock,
@@ -17,33 +18,63 @@
   plover-stroke,
   wrapQtAppsHook,
 }:
-buildPythonPackage rec {
-  pname = "plover";
-  version = "4.0.0rc2";
+let
+  plover = python3Packages.buildPythonPackage rec {
+    pname = "plover";
+    version = "4.0.0rc2";
+    pyproject = true;
+    build-system = [ setuptools ];
 
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "OpenSteno Plover stenography software";
-    maintainers = with maintainers; [ twey kovirobi ];
-    license     = licenses.gpl2;
-  };
+    meta = with lib; {
+      broken = stdenv.hostPlatform.isDarwin;
+      description = "OpenSteno Plover stenography software";
+      maintainers = with maintainers; [
+        twey
+        kovirobi
+      ];
+      license = licenses.gpl2;
+    };
 
-  src = fetchFromGitHub {
-    owner = "openstenoproject";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-rmMec/BbvOJ92u8Tmp3Kv2YezzJxB/L8UrDntTDSKj4=";
-  };
+    src = fetchFromGitHub {
+      owner = "openstenoproject";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "sha256-rmMec/BbvOJ92u8Tmp3Kv2YezzJxB/L8UrDntTDSKj4=";
+    };
 
-  # I'm not sure why we don't find PyQt5 here but there's a similar
-  # sed on many of the platforms Plover builds for
-  postPatch = "sed -i /PyQt5/d setup.cfg";
+    # I'm not sure why we don't find PyQt5 here but there's a similar
+    # sed on many of the platforms Plover builds for
+    postPatch = "sed -i /PyQt5/d setup.cfg";
 
-  nativeCheckInputs = [ pytest mock ];
-  nativeBuildInputs = [ wrapQtAppsHook ];
-  propagatedBuildInputs = [ babel pyqt5 xlib pyserial appdirs wcwidth setuptools rtf-tokenize plover-stroke ];
+    nativeCheckInputs = [
+      pytest
+      mock
+    ];
+    nativeBuildInputs = [ wrapQtAppsHook ];
+    propagatedBuildInputs = [
+      babel
+      pyqt5
+      xlib
+      pyserial
+      appdirs
+      wcwidth
+      setuptools
+      rtf-tokenize
+      plover-stroke
+    ];
+
+    preFixup = ''
+      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    '';
+  };
 
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
+  plugins = lib.attrsets.mapAttrs' (name: value: {
+    name = builtins.substring 7 (builtins.stringLength name) name;
+    inherit value;
+  }) (lib.attrsets.filterAttrs (k: v: lib.strings.hasPrefix "plover-" k) python3Packages);
+in
+plover
+// {
+  inherit plugins;
+  withPlugins = ps: python3Packages.python.withPackages (_: ps plugins);
 }
