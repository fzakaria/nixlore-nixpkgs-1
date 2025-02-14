From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pythonPackages.pythonRelaxBuildDepsHook: init
Date: Fri, 14 Feb 2025 19:39:21 +0000
Message-ID: <382125.patch.e90a930b8c03@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125/commits/e90a930b8c03f5bdb35159de30d8eb6a72aac52a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     | 24 +++++++++++++
 .../hooks/python-relax-build-deps-hook.py     | 35 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d8b8f661ee2a..0e39d81352af 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -277,6 +277,30 @@ in
     } ./python-recompile-bytecode-hook.sh
   ) { };
 
+  pythonRelaxBuildDepsHook = callPackage (
+    {
+      makePythonHook,
+      writeTextFile,
+      packaging,
+      tomlkit,
+    }:
+    makePythonHook
+      {
+        name = "python-relax-build-deps-hook";
+      }
+      (writeTextFile {
+        name = "python-relax-build-deps-hook.sh";
+        text = ''
+          _pythonRelaxBuildDepsHook() {
+            PYTHONPATH="${packaging}/${pythonSitePackages}:${tomlkit}/${pythonSitePackages}:$PYTHONPATH" \
+              ${pythonInterpreter} ${./python-relax-build-deps-hook.py}
+          }
+
+          preConfigureHooks+=(_pythonRelaxBuildDepsHook)
+        '';
+      })
+  ) { };
+
   pythonRelaxDepsHook = callPackage (
     { makePythonHook, wheel }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
new file mode 100644
index 000000000000..376df1960d44
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
@@ -0,0 +1,35 @@
+from os import environ
+from packaging.requirements import Requirement
+from packaging.specifiers import SpecifierSet
+from pathlib import Path
+import json, tomlkit
+
+
+nixAttrs = json.load(Path(environ['NIX_ATTRS_JSON_FILE']).open())
+removeDeps = frozenset(nixAttrs.get("pythonRemoveBuildDeps", []))
+
+relaxDeps = nixAttrs.get("pythonRelaxBuildDeps", {})
+if isinstance(relaxDeps, list):
+    relaxDeps = { req.name: req for req in map(Requirement, relaxDeps) }
+else:
+    # No support (yet?) for `pythonRelaxBuildDeps.foo = ">1, <2";`; see
+    #  https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1956658253
+    raise ValueError(f"Expected a list for `pythonRelaxBuildDeps`, was '{type(relaxDeps)}'")
+
+overlappingDeps = removeDeps.intersection(relaxDeps)
+if overlappingDeps:
+    raise ValueError(
+        "The following dependencies occur in both 'pythonRelaxBuildDeps` and 'pythonRemoveBuildDeps`: " + \
+        ", ".join(overlappingDeps)
+    )
+
+pyPrjPath = Path("pyproject.toml")
+pyProject = tomlkit.load(pyPrjPath.open())
+
+pyProject['build-system']['requires'] = [
+    str(relaxDeps[req.name]) if req.name in relaxDeps else orig
+    for req, orig in ((Requirement(orig), orig) for orig in pyProject['build-system']['requires'])
+    if req.name not in removeDeps
+]
+
+tomlkit.dump(pyProject, pyPrjPath.open("w"))
