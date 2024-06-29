From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python312Packages.pydantic: patch to work with python 3.12.4
Date: Sat, 29 Jun 2024 10:10:20 +0000
Message-ID: <323338.patch.ff8149e411b5@nixpkgs.nixlore.dev>
In-Reply-To: <323338@nixpkgs.nixlore.dev>
References: <323338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323338/commits/ff8149e411b576f3c4450fd4dd49cf442806c9e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mostly copy&paste from 10a52dcfd3726f112f5c975e006206ef3ebfd4b1
Example log:
  https://hydra.nixos.org/build/263580234/nixlog/2/tail
---
 .../python-modules/pydantic/default.nix       |  1 +
 .../pydantic/python3.12.4-compat.patch        | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic/python3.12.4-compat.patch

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index e9d181b65789..278788bb81e5 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
       url = "https://github.com/pydantic/pydantic/commit/825a6920e177a3b65836c13c7f37d82b810ce482.patch";
       hash = "sha256-Dap5DtDzHw0jS/QUo5CRI9sLDJ719GRyC4ZNDWEdzus=";
     })
+    ./python3.12.4-compat.patch
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
diff --git a/pkgs/development/python-modules/pydantic/python3.12.4-compat.patch b/pkgs/development/python-modules/pydantic/python3.12.4-compat.patch
new file mode 100644
index 000000000000..3cd045daed0f
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/python3.12.4-compat.patch
@@ -0,0 +1,22 @@
+--- a/pydantic/v1/typing.py
++++ b/pydantic/v1/typing.py
+@@ -58,13 +58,18 @@
+     def evaluate_forwardref(type_: ForwardRef, globalns: Any, localns: Any) -> Any:
+         return type_._evaluate(globalns, localns)
+ 
+-else:
++elif sys.version_info < (3, 12, 4):
+ 
+     def evaluate_forwardref(type_: ForwardRef, globalns: Any, localns: Any) -> Any:
+         # Even though it is the right signature for python 3.9, mypy complains with
+         # `error: Too many arguments for "_evaluate" of "ForwardRef"` hence the cast...
+         return cast(Any, type_)._evaluate(globalns, localns, set())
+ 
++else:
++
++    def evaluate_forwardref(type_: ForwardRef, globalns: Any, localns: Any) -> Any:
++        return cast(Any, type_)._evaluate(globalns, localns, type_params=set(), recursive_guard=set())
++
+ 
+ if sys.version_info < (3, 9):
+     # Ensure we always get all the whole `Annotated` hint, not just the annotated type.
