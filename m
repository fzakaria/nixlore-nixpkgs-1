From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.nose: Fix nosetests distutils command
Date: Sun, 04 Aug 2024 11:48:37 +0000
Message-ID: <332225.patch.da0dee5d25f0@nixpkgs.nixlore.dev>
In-Reply-To: <332225@nixpkgs.nixlore.dev>
References: <332225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332225/commits/da0dee5d25f0284b537b1667f4f5ad447cd519f2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, entry-points were not installed breaking `setup.py nosetests`.
Since this is a dead project and I only need it to migrate away from it,
let’s write the entry points manually.

Additionally, it was using `inspect.getargspec`, which was removed in Python 3.6.1.
Let’s apply an umerged upstream patch to use `inspect.signature` from Python 3.3 instead.
I have removed the fallback branches from the patch since we do not need to support Python < 3.3.
---
 .../python-modules/nose/default.nix           | 20 ++++++-
 .../python-modules/nose/inspect-args.patch    | 56 +++++++++++++++++++
 2 files changed, 75 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/nose/inspect-args.patch

diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
index 308039cc61d7..6770867354f1 100644
--- a/pkgs/development/python-modules/nose/default.nix
+++ b/pkgs/development/python-modules/nose/default.nix
@@ -22,7 +22,13 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  patches = lib.optional isPy3k [ ./0001-nose-python-3.12-fixes.patch ];
+  patches = lib.optionals isPy3k [
+    ./0001-nose-python-3.12-fixes.patch
+
+    # Fix compatibility with Python ≥ 3.6
+    # Trimmed down https://github.com/nose-devs/nose/pull/952
+    ./inspect-args.patch
+  ];
 
   postPatch = ''
     substituteInPlace setup.py \
@@ -39,6 +45,18 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ coverage ];
 
+  postInstall = ''
+    # For some reason this does not get installed, breaking `setup.py nosetests` command.
+    # https://github.com/nose-devs/nose/issues/873
+    # Based on https://github.com/nose-devs/nose/blob/release_1.3.7/setup.py#L31
+    echo > $out/${python.sitePackages}/nose-${version}.dist-info/entry_points.txt '[console_scripts]
+    nosetests = nose:run_exit
+    nosetests-${python.pythonVersion} = nose:run_exit
+
+    [distutils.commands]
+    nosetests = nose.commands:nosetests'
+  '';
+
   doCheck = false; # lot's of transient errors, too much hassle
   checkPhase =
     if isPy3k then
diff --git a/pkgs/development/python-modules/nose/inspect-args.patch b/pkgs/development/python-modules/nose/inspect-args.patch
new file mode 100644
index 000000000000..0a6f27530f5f
--- /dev/null
+++ b/pkgs/development/python-modules/nose/inspect-args.patch
@@ -0,0 +1,56 @@
+diff --git a/nose/plugins/manager.py b/nose/plugins/manager.py
+index 04593f56..c7d882c7 100644
+--- a/nose/plugins/manager.py
++++ b/nose/plugins/manager.py
+@@ -104,8 +104,16 @@ def addPlugin(self, plugin, call):
+         """
+         meth = getattr(plugin, call, None)
+         if meth is not None:
+-            if call == 'loadTestsFromModule' and \
+-                    len(inspect.getargspec(meth)[0]) == 2:
++            sig = inspect.signature(meth)
++            bl = set([inspect.Parameter.VAR_KEYWORD,
++                      inspect.Parameter.VAR_POSITIONAL,
++                      inspect.Parameter.KEYWORD_ONLY])
++            args = [k for k, v in sig.parameters.items()
++                    if v.kind not in bl]
++            arg_len = len(args)
++            if hasattr(meth, '__self__'):
++                arg_len += 1
++            if call == 'loadTestsFromModule' and arg_len == 2:
+                 orig_meth = meth
+                 meth = lambda module, path, **kwargs: orig_meth(module)
+             self.plugins.append((plugin, meth))
+diff --git a/nose/util.py b/nose/util.py
+index bfe16589..9ec9c3ed 100644
+--- a/nose/util.py
++++ b/nose/util.py
+@@ -449,16 +449,23 @@ def try_run(obj, names):
+             if type(obj) == types.ModuleType:
+                 # py.test compatibility
+                 if isinstance(func, types.FunctionType):
+-                    args, varargs, varkw, defaults = \
+-                        inspect.getargspec(func)
++                    sig = inspect.signature(func)
++                    bl = set([inspect.Parameter.VAR_KEYWORD,
++                              inspect.Parameter.VAR_POSITIONAL,
++                              inspect.Parameter.KEYWORD_ONLY])
++                    args = [k for k, v in sig.parameters.items()
++                            if v.kind not in bl]
+                 else:
+                     # Not a function. If it's callable, call it anyway
+                     if hasattr(func, '__call__') and not inspect.ismethod(func):
+                         func = func.__call__
+                     try:
+-                        args, varargs, varkw, defaults = \
+-                            inspect.getargspec(func)
+-                        args.pop(0) # pop the self off
++                        sig = inspect.signature(func)
++                        bl = set([inspect.Parameter.VAR_KEYWORD,
++                                  inspect.Parameter.VAR_POSITIONAL,
++                                  inspect.Parameter.KEYWORD_ONLY])
++                        args = [k for k, v in sig.parameters.items()
++                                if v.kind not in bl]
+                     except TypeError:
+                         raise TypeError("Attribute %s of %r is not a python "
+                                         "function. Only functions or callables"
