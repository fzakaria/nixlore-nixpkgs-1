From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.textual-textarea: fix build with textual 2.0.0
Date: Sun, 16 Feb 2025 12:32:15 +0000
Message-ID: <382551.patch.3e640d35722d@nixpkgs.nixlore.dev>
In-Reply-To: <382551@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551/commits/3e640d35722df29c2fee8cbbf5825edb86c7310c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-textarea/default.nix              | 14 ++++++
 .../textual-textarea/textual-2.0.0.diff       | 48 +++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-textarea/textual-2.0.0.diff

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 7415cf0588ec..bdbcbe72571f 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -24,6 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-aaeXgD6RMQ3tlK5H/2lk3ueTyA3yYjHrYL51w/1tvSI=";
   };
 
+  patches = [
+    # https://github.com/tconbeer/textual-textarea/issues/296
+    ./textual-2.0.0.diff
+  ];
+
+  pythonRelaxDeps = [
+    "textual"
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -38,6 +47,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "textual_textarea" ];
 
+  disabledTestPaths = [
+    # https://github.com/tconbeer/textual-textarea/issues/296
+    "tests/functional_tests/test_textarea.py"
+  ];
+
   meta = {
     description = "A text area (multi-line input) with syntax highlighting for Textual";
     homepage = "https://github.com/tconbeer/textual-textarea";
diff --git a/pkgs/development/python-modules/textual-textarea/textual-2.0.0.diff b/pkgs/development/python-modules/textual-textarea/textual-2.0.0.diff
new file mode 100644
index 000000000000..205ce76033cb
--- /dev/null
+++ b/pkgs/development/python-modules/textual-textarea/textual-2.0.0.diff
@@ -0,0 +1,48 @@
+diff --git a/src/textual_textarea/autocomplete.py b/src/textual_textarea/autocomplete.py
+index 51fa81d..a64f9ab 100644
+--- a/src/textual_textarea/autocomplete.py
++++ b/src/textual_textarea/autocomplete.py
+@@ -13,7 +13,7 @@ from textual.message import Message
+ from textual.reactive import Reactive, reactive
+ from textual.widget import Widget
+ from textual.widgets import OptionList
+-from textual.widgets._option_list import NewOptionListContent
++from textual.widgets._option_list import OptionListContent
+ from textual.widgets.option_list import Option
+ 
+ from textual_textarea.messages import TextAreaHideCompletionList
+@@ -44,6 +44,8 @@ class CompletionList(OptionList, can_focus=False, inherit_bindings=False):
+         width: 40;
+         max-height: 8;
+         display: none;
++        text-wrap: nowrap;
++        text-overflow: ellipsis;
+     }
+     CompletionList.open {
+         display: block;
+@@ -71,14 +73,14 @@ class CompletionList(OptionList, can_focus=False, inherit_bindings=False):
+ 
+     def __init__(
+         self,
+-        *content: NewOptionListContent,
++        *content: OptionListContent,
+         name: str | None = None,
+         id: str | None = None,  # noqa: A002
+         classes: str | None = None,
+         disabled: bool = False,
+     ):
+         super().__init__(
+-            *content, name=name, id=id, classes=classes, disabled=disabled, wrap=False
++            *content, name=name, id=id, classes=classes, disabled=disabled
+         )
+ 
+     def set_offset(self, x_offset: int, y_offset: int) -> None:
+@@ -187,7 +189,7 @@ class CompletionList(OptionList, can_focus=False, inherit_bindings=False):
+                 self.y_offset,
+             )
+ 
+-        self.add_options(items=items)
++        self.add_options(new_options=items)
+         self.action_first()
+         self.additional_x_offset = additional_x_offset
+         self.is_open = True
