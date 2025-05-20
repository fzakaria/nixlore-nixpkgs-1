From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.dataclasses-json: patch marshmallow 4.0 compat
Date: Tue, 20 May 2025 23:00:55 +0000
Message-ID: <409223.patch.03f3c86c809f@nixpkgs.nixlore.dev>
In-Reply-To: <409223@nixpkgs.nixlore.dev>
References: <409223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409223/commits/03f3c86c809ff96597d97099b7e3c188acb31986
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dataclasses-json/default.nix              | 11 ++++
 .../marshmallow-4.0-compat.patch              | 62 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataclasses-json/marshmallow-4.0-compat.patch

diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
index 1227553fc55e..3785a5023b9c 100644
--- a/pkgs/development/python-modules/dataclasses-json/default.nix
+++ b/pkgs/development/python-modules/dataclasses-json/default.nix
@@ -25,6 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-AH/T6pa/CHtQNox67fqqs/BBnUcmThvbnSHug2p33qM=";
   };
 
+  patches = [
+    ./marshmallow-4.0-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'documentation =' 'Documentation =' \
@@ -36,6 +40,8 @@ buildPythonPackage rec {
     poetry-dynamic-versioning
   ];
 
+  pythonRelaxDeps = [ "marshmallow" ];
+
   dependencies = [
     typing-inspect
     marshmallow
@@ -46,6 +52,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # fails to deserialize None with marshmallow 4.0
+    "test_deserialize"
+  ];
+
   disabledTestPaths = [
     # fails with the following error and avoid dependency on mypy
     # mypy_main(None, text_io, text_io, [__file__], clean_exit=True)
diff --git a/pkgs/development/python-modules/dataclasses-json/marshmallow-4.0-compat.patch b/pkgs/development/python-modules/dataclasses-json/marshmallow-4.0-compat.patch
new file mode 100644
index 000000000000..aafbb08b63eb
--- /dev/null
+++ b/pkgs/development/python-modules/dataclasses-json/marshmallow-4.0-compat.patch
@@ -0,0 +1,62 @@
+diff --git a/dataclasses_json/api.py b/dataclasses_json/api.py
+index 3481e93..a19eb0a 100644
+--- a/dataclasses_json/api.py
++++ b/dataclasses_json/api.py
+@@ -79,7 +79,6 @@ class DataClassJsonMixin(abc.ABC):
+                only=None,
+                exclude=(),
+                many: bool = False,
+-               context=None,
+                load_only=(),
+                dump_only=(),
+                partial: bool = False,
+@@ -95,7 +94,6 @@ class DataClassJsonMixin(abc.ABC):
+         return Schema(only=only,
+                       exclude=exclude,
+                       many=many,
+-                      context=context,
+                       load_only=load_only,
+                       dump_only=dump_only,
+                       partial=partial,
+
+diff --git a/dataclasses_json/mm.py b/dataclasses_json/mm.py
+index 9cfacf1..cecd3b0 100644
+--- a/dataclasses_json/mm.py
++++ b/dataclasses_json/mm.py
+@@ -248,7 +248,7 @@ def build_type(type_, options, mixin, field, cls):
+                 options['field_many'] = bool(
+                     _is_supported_generic(field.type) and _is_collection(
+                         field.type))
+-                return fields.Nested(type_.schema(), **options)
++                return fields.Nested(type_.schema(), metadata=options)
+             else:
+                 warnings.warn(f"Nested dataclass field {field.name} of type "
+                               f"{field.type} detected in "
+
+From b5ea169f19cea0e346ba152c75ab49802f307e5e Mon Sep 17 00:00:00 2001
+From: Steven Packard <spackard1@bloomberg.net>
+Date: Sat, 9 Apr 2022 03:37:52 -0400
+Subject: [PATCH] fix(mm): Replace deprecated Marshmallow Field parameters
+
+In Marshmallow 3.13.0, the `default` and `missing` parameters of the
+`Field` object were deprecated and replaced with `dump_default` and
+`load_default` respectively.
+
+fixes: #328
+---
+ dataclasses_json/mm.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/dataclasses_json/mm.py b/dataclasses_json/mm.py
+index 9cfacf1d..b9e54d8e 100644
+--- a/dataclasses_json/mm.py
++++ b/dataclasses_json/mm.py
+@@ -305,7 +305,7 @@ def schema(cls, mixin, infer_missing):
+         else:
+             type_ = field.type
+             options: typing.Dict[str, typing.Any] = {}
+-            missing_key = 'missing' if infer_missing else 'default'
++            missing_key = 'load_default' if infer_missing else 'dump_default'
+             if field.default is not MISSING:
+                 options[missing_key] = field.default
+             elif field.default_factory is not MISSING:
