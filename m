From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeysnail: fix build
Date: Wed, 26 Feb 2025 22:20:48 +0000
Message-ID: <385401.patch.99142b983957@nixpkgs.nixlore.dev>
In-Reply-To: <385401@nixpkgs.nixlore.dev>
References: <385401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385401/commits/99142b983957f5928bd745704efc1aada8fe98d2
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xk/xkeysnail/browser-emacs-bindings.py    | 53 -------------------
 pkgs/by-name/xk/xkeysnail/emacs.py            | 52 ++++++++++++++++++
 pkgs/by-name/xk/xkeysnail/package.nix         | 22 ++++----
 3 files changed, 63 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/xk/xkeysnail/browser-emacs-bindings.py
 create mode 100644 pkgs/by-name/xk/xkeysnail/emacs.py

diff --git a/pkgs/by-name/xk/xkeysnail/browser-emacs-bindings.py b/pkgs/by-name/xk/xkeysnail/browser-emacs-bindings.py
deleted file mode 100644
index 347ac17d33fc..000000000000
--- a/pkgs/by-name/xk/xkeysnail/browser-emacs-bindings.py
+++ /dev/null
@@ -1,53 +0,0 @@
-# -*- coding: utf-8 -*-
-import re
-from xkeysnail.transform import *
-
-aa = False
-def aa_setvar(v):
-    def _aa_setvar():
-        transform._mark_set = False
-        global aa; aa = v
-    return _aa_setvar
-def aa_ifvar():
-    def _aa_ifvar():
-        transform._mark_set = False
-        global aa
-        if aa: aa = False; return K("esc")
-        return K("enter")
-    return _aa_ifvar
-def aa_flipmark():
-    def _aa_flipmark():
-        transform._mark_set = not transform._mark_set;
-    return _aa_flipmark
-
-define_keymap(re.compile("Google-chrome|Chromium-browser|firefox"), {
-    K("C-b"): with_mark(K("left")),
-    K("C-f"): with_mark(K("right")),
-    K("C-p"): with_mark(K("up")),
-    K("C-n"): with_mark(K("down")),
-    K("M-b"): with_mark(K("C-left")),
-    K("M-f"): with_mark(K("C-right")),
-    K("C-a"): with_mark(K("home")),
-    K("C-e"): with_mark(K("end")),
-
-    K("C-w"): [K("C-x"), set_mark(False)],
-    K("M-w"): [K("C-c"), K("right"), set_mark(False)],
-    K("C-y"): [K("C-v"), set_mark(False)],
-    K("C-k"): [K("Shift-end"), K("C-x"), set_mark(False)],
-    K("C-d"): [K("delete"), set_mark(False)],
-    K("M-d"): [K("C-delete"), set_mark(False)],
-    K("M-backspace"): [K("C-backspace"), set_mark(False)],
-
-    K("C-slash"): [K("C-z"), set_mark(False)],
-    K("C-space"): aa_flipmark(),
-    K("C-M-space"): with_or_set_mark(K("C-right")),
-
-    # K("C-s"): K("F3"),
-    # K("C-r"): K("Shift-F3"),
-    # K("C-g"): [K("esc"), set_mark(False)]
-
-    K("C-s"): [K("F3"), aa_setvar(True)],
-    K("C-r"): [K("Shift-F3"), aa_setvar(True)],
-    K("C-g"): [K("esc"), aa_setvar(False)],
-    K("enter"): aa_ifvar()
-})
diff --git a/pkgs/by-name/xk/xkeysnail/emacs.py b/pkgs/by-name/xk/xkeysnail/emacs.py
new file mode 100644
index 000000000000..0df5042e277a
--- /dev/null
+++ b/pkgs/by-name/xk/xkeysnail/emacs.py
@@ -0,0 +1,52 @@
+# -*- coding: utf-8 -*-
+import re
+from xkeysnail.transform import *
+
+aa = False
+def aaset(v):
+    def _aaset():
+        transform._mark_set = False
+        global aa; aa = v
+    return _aaset
+def aaif():
+    def _aaif():
+        global aa; transform._mark_set = False
+        if aa: aa = False; return K("esc")
+        return K("enter")
+    return _aaif
+def aaflip():
+    def _aaflip():
+        transform._mark_set = not transform._mark_set;
+    return _aaflip
+
+define_keymap(re.compile("Google-chrome|Chromium-browser|firefox"), {
+    K("C-b"): with_mark(K("left")),
+    K("C-f"): with_mark(K("right")),
+    K("C-p"): with_mark(K("up")),
+    K("C-n"): with_mark(K("down")),
+    K("M-b"): with_mark(K("C-left")),
+    K("M-f"): with_mark(K("C-right")),
+    K("C-a"): with_mark(K("home")),
+    K("C-e"): with_mark(K("end")),
+
+    K("C-w"): [K("C-x"), set_mark(False)],
+    K("M-w"): [K("C-c"), K("right"), set_mark(False)],
+    K("C-y"): [K("C-v"), set_mark(False)],
+    K("C-k"): [K("Shift-end"), K("C-x"), set_mark(False)],
+    K("C-d"): [K("delete"), set_mark(False)],
+    K("M-d"): [K("C-delete"), set_mark(False)],
+    K("M-backspace"): [K("C-backspace"), set_mark(False)],
+    K("C-slash"): [K("C-z"), set_mark(False)],
+
+    K("C-space"): aaflip(),
+    # K("C-space"): set_mark(True),
+    K("C-M-space"): with_or_set_mark(K("C-right")),
+
+    K("enter"): aaif(),
+    K("C-s"): [K("F3"), aaset(True)],
+    K("C-r"): [K("Shift-F3"), aaset(True)],
+    K("C-g"): [K("esc"), aaset(False)]
+    # K("C-s"): K("F3"),
+    # K("C-r"): K("Shift-F3"),
+    # K("C-g"): [K("esc"), set_mark(False)]
+})
diff --git a/pkgs/by-name/xk/xkeysnail/package.nix b/pkgs/by-name/xk/xkeysnail/package.nix
index 3ab9d84f5481..4ebbfe05edd7 100644
--- a/pkgs/by-name/xk/xkeysnail/package.nix
+++ b/pkgs/by-name/xk/xkeysnail/package.nix
@@ -1,22 +1,28 @@
 {
   lib,
   fetchFromGitHub,
-  makeWrapper,
   python3Packages,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "xkeysnail";
-  version = "0.4.0";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "mooz";
     repo = pname;
     rev = "bf3c93b4fe6efd42893db4e6588e5ef1c4909cfb";
-    sha256 = "0plcpb4ndzfsd5hj32m0g32swnhyph9sd759cdhhzmjvlq3j8q6p";
+    hash = "sha256-12AkB6Zb1g9hY6mcphO8HlquxXigiiFhadr9Zsm6jF4=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/mooz/xkeysnail/commit/457ab424fb32c4bfc6e6ea307752a2ce5d77853b.patch";
+      hash = "sha256-yqsAfn3SibRW2clbtVwVZi1dJ8pAiXoYpittpz7S/wU=";
+    })
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     evdev
     xlib
@@ -24,15 +30,9 @@ python3Packages.buildPythonApplication rec {
     appdirs
   ];
 
-  doCheck = false;
-
   postInstall = ''
-    mkdir -p $out/share
-    cp ./example/config.py $out/share/example.py
-    cp ${./browser-emacs-bindings.py} $out/share/browser.py
+    install -Dm444 ${./emacs.py} $out/share/browser.py
 
-    makeWrapper $out/bin/xkeysnail $out/bin/xkeysnail-example \
-      --add-flags "-q" --add-flags "$out/share/example.py"
     makeWrapper $out/bin/xkeysnail $out/bin/xkeysnail-browser \
       --add-flags "-q" --add-flags "$out/share/browser.py"
   '';
