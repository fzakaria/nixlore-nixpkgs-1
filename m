From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.pythonRelaxBuildDepsHook: clarify and comment
Date: Fri, 14 Feb 2025 19:39:24 +0000
Message-ID: <382125.patch.7317d0f0b4dc@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125/commits/7317d0f0b4dc894018fdc5ef1448b96110aaf42a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixed a minor bug: `pythonRelaxBuildDeps` was defaulting to `{}`, not `[]`
---
 .../hooks/python-relax-build-deps-hook.py     | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
index 376df1960d44..18c9ad63db8f 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
+++ b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
@@ -5,24 +5,28 @@ from pathlib import Path
 import json, tomlkit
 
 
+# JSON input is expected, so the derivation must set __structuredAttrs
 nixAttrs = json.load(Path(environ['NIX_ATTRS_JSON_FILE']).open())
 removeDeps = frozenset(nixAttrs.get("pythonRemoveBuildDeps", []))
 
-relaxDeps = nixAttrs.get("pythonRelaxBuildDeps", {})
-if isinstance(relaxDeps, list):
-    relaxDeps = { req.name: req for req in map(Requirement, relaxDeps) }
-else:
-    # No support (yet?) for `pythonRelaxBuildDeps.foo = ">1, <2";`; see
-    #  https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1956658253
-    raise ValueError(f"Expected a list for `pythonRelaxBuildDeps`, was '{type(relaxDeps)}'")
+match nixAttrs.get("pythonRelaxBuildDeps", []):
+    case [ *requirements ]:
+        relaxDeps = { req.name: req for req in map(Requirement, requirements) }
+    case _:
+        # No support (yet?) for `pythonRelaxBuildDeps.foo = ">1, <2";`; see
+        #  https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1956658253
+        raise ValueError(f"Expected a list for `pythonRelaxBuildDeps`, was '{type(relaxDeps)}'")
 
-overlappingDeps = removeDeps.intersection(relaxDeps)
-if overlappingDeps:
-    raise ValueError(
-        "The following dependencies occur in both 'pythonRelaxBuildDeps` and 'pythonRemoveBuildDeps`: " + \
-        ", ".join(overlappingDeps)
-    )
+# Quick input validation
+match removeDeps.intersection(relaxDeps):
+    case []: pass
+    case [ *overlap ]:
+        raise ValueError(
+            "The following dependencies occur in both 'pythonRelaxBuildDeps` and 'pythonRemoveBuildDeps`: " + \
+            ", ".join(overlappingDeps)
+        )
 
+# Parse pyproject.toml, update as needed, and write back out
 pyPrjPath = Path("pyproject.toml")
 pyProject = tomlkit.load(pyPrjPath.open())
 
