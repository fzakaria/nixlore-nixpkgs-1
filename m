From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dragonfly: refactor
Date: Fri, 18 Oct 2024 19:08:09 +0000
Message-ID: <349603.patch.6d9e33719a7d@nixpkgs.nixlore.dev>
In-Reply-To: <349603@nixpkgs.nixlore.dev>
References: <349603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349603/commits/6d9e33719a7d690b78cda1ceb5a1184cdeba6308
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dragonfly/default.nix      | 66 +++++++++++--------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
index 072192a23b5d..9ae5f9c4b816 100644
--- a/pkgs/development/python-modules/dragonfly/default.nix
+++ b/pkgs/development/python-modules/dragonfly/default.nix
@@ -1,69 +1,76 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   decorator,
+  fetchFromGitHub,
+  json-rpc,
+  kaldi-active-grammar,
+  lark,
   packaging,
+  psutil,
   pynput,
-  regex,
-  lark,
-  enum34,
   pyperclip,
-  six,
+  pythonOlder,
+  regex,
   requests,
-  psutil,
-  json-rpc,
-  werkzeug,
-  kaldi-active-grammar,
+  setuptools,
+  six,
   sounddevice,
   webrtcvad,
-  setuptools,
-  xdotool,
+  werkzeug,
   wmctrl,
+  xdotool,
   xorg,
 }:
 
 buildPythonPackage rec {
   pname = "dragonfly";
   version = "0.35.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "dictation-toolbox";
-    repo = pname;
-    rev = version;
+    repo = "dragonfly";
+    rev = "refs/tags/${version}";
     hash = "sha256-sqEEEr5/KG3cn4rmOGJt9zMNAjeLO6h3NJgg0EyewrM=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace 'lark-parser == 0.8.*' 'lark'
     substituteInPlace dragonfly/actions/keyboard/_x11_xdotool.py \
-      --replace 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
     substituteInPlace dragonfly/windows/x11_window.py \
-      --replace 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
-      --replace 'xprop = "xprop"'${" "}'xprop = "${xorg.xprop}/bin/xprop"' \
-      --replace 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
+      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xorg.xprop}/bin/xprop"' \
+      --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
   '';
 
+  pythonRemoveDeps = [ "lark-parser" ];
+
   propagatedBuildInputs = [
     decorator
+    json-rpc
+    lark
     packaging
+    psutil
     pynput
-    regex
-    lark
-    enum34
     pyperclip
-    six
+    regex
     requests
-    psutil
-    json-rpc
-    werkzeug
-    kaldi-active-grammar # for the Kaldi engine
-    sounddevice
-    webrtcvad
     setuptools # needs pkg_resources at runtime
+    six
+    werkzeug
   ];
 
+  optional-dependencies = {
+    kaldi = [
+      kaldi-active-grammar
+      sounddevice
+      webrtcvad
+    ];
+  };
+
   # Too many tests fail because of the unusual environment or
   # because of the missing dependencies for some of the engines.
   doCheck = false;
@@ -73,6 +80,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Speech recognition framework allowing powerful Python-based scripting";
     homepage = "https://github.com/dictation-toolbox/dragonfly";
+    changelog = "https://github.com/dictation-toolbox/dragonfly/blob/${version}/CHANGELOG.rst";
     license = licenses.lgpl3Plus;
     maintainers = [ ];
   };
