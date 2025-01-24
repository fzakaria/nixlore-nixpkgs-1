From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-cmdb: add a patch to use importlib instead of imp module
Date: Fri, 24 Jan 2025 04:11:08 +0000
Message-ID: <376295.patch.e1af1013d99d@nixpkgs.nixlore.dev>
In-Reply-To: <376295@nixpkgs.nixlore.dev>
References: <376295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376295/commits/e1af1013d99d516e0a3a1618b19a3255eb649584
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent Python versions removed imp module in favor of importlib. While
ansible-cmdb project hasn’t seen any updates for a few years and still
uses imp module upstream, we can apply a small patch to use importlib
instead.

This change fixes failing tests for this package due to a Python version
bump in Nixpkgs.
---
 pkgs/by-name/an/ansible-cmdb/importlib.patch | 47 ++++++++++++++++++++
 pkgs/by-name/an/ansible-cmdb/package.nix     |  3 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/an/ansible-cmdb/importlib.patch

diff --git a/pkgs/by-name/an/ansible-cmdb/importlib.patch b/pkgs/by-name/an/ansible-cmdb/importlib.patch
new file mode 100644
index 000000000000..22718216c31c
--- /dev/null
+++ b/pkgs/by-name/an/ansible-cmdb/importlib.patch
@@ -0,0 +1,47 @@
+diff --git a/src/ansiblecmdb/parser.py b/src/ansiblecmdb/parser.py
+index 3b3a885..5194b20 100644
+--- a/src/ansiblecmdb/parser.py
++++ b/src/ansiblecmdb/parser.py
+@@ -115,7 +115,7 @@ class HostsParser(object):
+         Returns:
+             ('children', 'prod')
+         """
+-        m = re.match("\[(.*)\]", line)
++        m = re.match(r"\[(.*)\]", line)
+         group_def = m.groups()[0]
+         if ':' in group_def:
+             group_name, group_type = group_def.split(':')
+diff --git a/src/ansiblecmdb/render.py b/src/ansiblecmdb/render.py
+index 6909457..f198b96 100644
+--- a/src/ansiblecmdb/render.py
++++ b/src/ansiblecmdb/render.py
+@@ -1,5 +1,5 @@
+ import os
+-import imp
++from importlib.util import spec_from_file_location, module_from_spec
+ from mako.template import Template
+ from mako.lookup import TemplateLookup
+ 
+@@ -59,5 +59,7 @@ class Render:
+         return template.render(hosts=hosts, **vars)
+ 
+     def _render_py(self, hosts, vars={}):
+-        module = imp.load_source('r', self.tpl_file)
++        spec = spec_from_file_location('r', self.tpl_file)
++        module = module_from_spec(spec)
++        spec.loader.exec_module(module)
+         return module.render(hosts, vars=vars, tpl_dirs=self.tpl_dirs)
+diff --git a/test/test.py b/test/test.py
+index 667c7a1..9867351 100644
+--- a/test/test.py
++++ b/test/test.py
+@@ -1,6 +1,5 @@
+ import sys
+ import unittest
+-import imp
+ import os
+ 
+ sys.path.insert(0, os.path.realpath('../lib'))
+-- 
+2.44.1
+
diff --git a/pkgs/by-name/an/ansible-cmdb/package.nix b/pkgs/by-name/an/ansible-cmdb/package.nix
index d88ae7ec2f63..743807db8ddd 100644
--- a/pkgs/by-name/an/ansible-cmdb/package.nix
+++ b/pkgs/by-name/an/ansible-cmdb/package.nix
@@ -34,6 +34,9 @@ buildPythonApplication {
     (replaceVars ./setup.patch {
       inherit version;
     })
+
+    # Use importlib instead of deprecated imp module.
+    ./importlib.patch
   ];
 
   build-system = [ setuptools ];
