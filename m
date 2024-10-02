From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 15:03:16 +0000
Message-ID: <345948.patch.af025c642b90@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948/commits/af025c642b901d1b7ee22b5de03dcaf043306eb6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/__init__.py |   6 +
 nixos/lib/test-driver/test_driver/driver.py   |  13 +-
 nixos/lib/test-driver/test_driver/rewrite.py  | 168 ++++++++++++++++++
 nixos/lib/testing/driver.nix                  |   9 +
 4 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 nixos/lib/test-driver/test_driver/rewrite.py

diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 42b6d29b7671..650d94932d50 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -102,6 +102,11 @@ def main() -> None:
         help="Enable JunitXML report generation to the given path",
         type=Path,
     )
+    arg_parser.add_argument(
+        "--no-rewrite-asserts",
+        help="Do not rewrite assert statements with debugging information",
+        action="store_true",
+    )
     arg_parser.add_argument(
         "testscript",
         action=EnvDefault,
@@ -132,6 +137,7 @@ def main() -> None:
         logger,
         args.keep_vm_state,
         args.global_timeout,
+        not args.no_rewrite_asserts,
     ) as driver:
         if args.interactive:
             history_dir = os.getcwd()
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 01b64b92e977..d0c3deef7516 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -3,6 +3,7 @@ import re
 import signal
 import tempfile
 import threading
+import types
 from contextlib import contextmanager
 from pathlib import Path
 from typing import Any, Callable, ContextManager, Dict, Iterator, List, Optional, Union
@@ -12,6 +13,7 @@ from colorama import Fore, Style
 from test_driver.logger import AbstractLogger
 from test_driver.machine import Machine, NixStartScript, retry
 from test_driver.polling_condition import PollingCondition
+from test_driver.rewrite import rewrite_and_compile_python_test_code
 from test_driver.vlan import VLan
 
 SENTINEL = object()
@@ -60,12 +62,14 @@ class Driver:
         logger: AbstractLogger,
         keep_vm_state: bool = False,
         global_timeout: int = 24 * 60 * 60 * 7,
+        rewrite_asserts: bool = True,
     ):
         self.tests = tests
         self.out_dir = out_dir
         self.global_timeout = global_timeout
         self.race_timer = threading.Timer(global_timeout, self.terminate_test)
         self.logger = logger
+        self.rewrite_asserts = rewrite_asserts
 
         tmp_dir = get_tmp_dir()
 
@@ -155,7 +159,14 @@ class Driver:
         """Run the test script"""
         with self.logger.nested("run the VM test script"):
             symbols = self.test_symbols()  # call eagerly
-            exec(self.tests, symbols, None)
+
+            tests: str | types.CodeType
+            if self.rewrite_asserts:
+                tests = rewrite_and_compile_python_test_code(self.tests)
+            else:
+                tests = self.tests
+
+            exec(tests, symbols, None)
 
     def run_tests(self) -> None:
         """Run the test script (for non-interactive test runs)"""
diff --git a/nixos/lib/test-driver/test_driver/rewrite.py b/nixos/lib/test-driver/test_driver/rewrite.py
new file mode 100644
index 000000000000..e3379837faeb
--- /dev/null
+++ b/nixos/lib/test-driver/test_driver/rewrite.py
@@ -0,0 +1,168 @@
+import ast
+import types
+import typing
+
+# inspired by https://github.com/pytest-dev/pytest/blob/main/src/_pytest/assertion/rewrite.py
+
+
+def rewrite_and_compile_python_test_code(source: str) -> types.CodeType:
+    tree = ast.parse(source, filename="<stdin>")
+    rewrite_test_code_ast(tree)
+    ast.fix_missing_locations(tree)
+    return compile(tree, "<stdin>", "exec", dont_inherit=True)
+
+
+def rewrite_test_code_ast(node: ast.AST) -> None:  # mutates node
+    """
+    Applies rewrite_assert_stmt to all ast.Assert statements in node
+    """
+    assert isinstance(node, ast.AST)
+
+    if isinstance(node, ast.Module):
+        if not node.body:
+            return
+
+    # recurse
+    if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
+        rewrite_test_code_ast(node)
+
+    # traverse
+    else:
+        for name, field in ast.iter_fields(node):
+            # expressions can't contain (assert) statements
+            if isinstance(field, ast.expr):
+                continue
+
+            # find asserts, rewrite or recurse
+            if isinstance(field, list):
+                new_field: list[ast.AST] = []
+                for i, child in enumerate(field):
+                    if isinstance(child, ast.Assert):
+                        new_field += rewrite_assert_stmt(child)
+                    else:
+                        new_field.append(child)
+                        rewrite_test_code_ast(child)
+                setattr(node, name, new_field)
+
+
+CMPOP_TO_STR: dict[type[ast.cmpop], str] = {
+    ast.Eq: "==",
+    ast.NotEq: "!=",
+    ast.Is: "is",
+    ast.IsNot: "is not",
+    ast.Lt: "<",
+    ast.LtE: "<=",
+    ast.Gt: ">",
+    ast.GtE: ">=",
+}
+
+_VARIABLE_NAME_COUNTER: int = 0
+
+
+def _mk_var_name() -> str:
+    global _VARIABLE_NAME_COUNTER
+    _VARIABLE_NAME_COUNTER += 1
+    # Use a character invalid in python identifiers to avoid name clashes
+    return f"@nixos_test_assert_{_VARIABLE_NAME_COUNTER}"
+
+
+def rewrite_assert_stmt(assert_node: ast.Assert) -> typing.Iterable[ast.stmt]:
+    """
+    Converts an assert statement into a sequence of statements
+
+        assert x == y != z
+
+    becomes
+
+        @nixos_test_assert_1 = x
+        @nixos_test_assert_2 = y
+        assert @nixos_test_assert_1 == @nixos_test_assert_2, \
+            f"(x == y)\n  {@nixos_test_assert_1!r} == {@nixos_test_assert_2!r}"
+        @nixos_test_assert_3 = z
+        assert @nixos_test_assert_2 != @nixos_test_assert_3, \
+            f"(y != z)\n  {@nixos_test_assert_2!r} != {@nixos_test_assert_3!r}"
+
+    Supported operands: ==, !=, is, is not, >, <, >=, >=
+    """
+    assert isinstance(assert_node, ast.Assert)
+
+    # in this case we already have a warning raised by python:
+    #     SyntaxWarning: assertion is always true, perhaps remove parentheses?
+    if isinstance(assert_node.test, ast.Tuple) and len(assert_node.test.elts) >= 1:
+        yield assert_node
+        return
+
+    # the assert already has a message
+    if assert_node.msg is not None:
+        yield assert_node
+        return
+
+    # if the assert is not one of the supported binary comparision ops, ignore
+    if not isinstance(assert_node.test, ast.Compare) or not all(
+        isinstance(op, (*CMPOP_TO_STR.keys(),)) for op in assert_node.test.ops
+    ):
+        yield assert_node
+        return
+
+    test_lhs_node: ast.expr = assert_node.test.left
+    test_rhs_nodes: list[ast.expr] = assert_node.test.comparators
+
+    # precompute lhs
+    test_lhs_name: str = _mk_var_name()
+    yield ast.Assign(
+        targets=[ast.Name(id=test_lhs_name, ctx=ast.Store())],
+        value=test_lhs_node,
+        lineno=assert_node.lineno,
+        end_lineno=assert_node.end_lineno,
+    )
+
+    # for each comparision, emit an assert with a more specific message
+    for i, (cmpop, test_rhs_node) in enumerate(
+        zip(assert_node.test.ops, test_rhs_nodes)
+    ):
+        test_rhs_name: str = _mk_var_name()
+
+        # precompute rhs
+        yield ast.Assign(
+            targets=[ast.Name(id=test_rhs_name, ctx=ast.Store())],
+            value=test_rhs_node,
+            lineno=assert_node.lineno,
+            end_lineno=assert_node.end_lineno,
+        )
+
+        if len(test_rhs_nodes) > 1:
+            subexpr = ast.Compare(
+                left=test_lhs_node, ops=[cmpop], comparators=[test_rhs_node]
+            )
+            msg_prefix = f"( {ast.unparse(subexpr)} )\n  "
+        else:
+            msg_prefix = ""
+
+        # assert lhs op rhs, f"{lhs"r} op {rhs!r}"
+        yield ast.Assert(
+            test=ast.Compare(
+                left=ast.Name(id=test_lhs_name, ctx=ast.Load()),
+                ops=[cmpop],
+                comparators=[ast.Name(id=test_rhs_name, ctx=ast.Load())],
+            ),
+            msg=ast.JoinedStr(
+                values=[
+                    ast.Constant(value=msg_prefix),
+                    ast.FormattedValue(
+                        value=ast.Name(id=test_lhs_name, ctx=ast.Load()),
+                        conversion=114,  # `!r` repr formatting
+                    ),
+                    ast.Constant(value=f" {CMPOP_TO_STR[cmpop.__class__]} "),
+                    ast.FormattedValue(
+                        value=ast.Name(id=test_rhs_name, ctx=ast.Load()),
+                        conversion=114,  # `!r` repr formatting
+                    ),
+                ],
+            ),
+            lineno=assert_node.lineno,
+            end_lineno=assert_node.end_lineno,
+        )
+
+        # set current rhs to next lhs
+        test_lhs_name = test_rhs_name
+        test_lhs_node = test_rhs_node
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index d4f8e0f0c6e3..e4d3ee0ecd6f 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -96,6 +96,7 @@ let
           --set testScript "$out/test-script" \
           --set globalTimeout "${toString config.globalTimeout}" \
           --set vlans '${toString vlans}' \
+          ${lib.optionalString (!config.rewriteAsserts) "--add-flags --no-rewrite-asserts"} \
           ${lib.escapeShellArgs (lib.concatMap (arg: ["--add-flags" arg]) config.extraDriverArgs)}
       '';
 
@@ -185,6 +186,14 @@ in
         This may speed up your iteration cycle, unless you're working on the [{option}`testScript`](#test-opt-testScript).
       '';
     };
+
+    rewriteAsserts = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to rewrite assert statements akin to what pytest does, for debugging purposes.
+      '';
+    };
   };
 
   config = {
