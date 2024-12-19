From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: handle errors better
Date: Thu, 19 Dec 2024 20:53:15 +0000
Message-ID: <366629.patch.213f4d95bf5f@nixpkgs.nixlore.dev>
In-Reply-To: <366629@nixpkgs.nixlore.dev>
References: <366629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366629/commits/213f4d95bf5f5f23ed21c1c708c91f94c8ac2039
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/luarocks-packages-updater/updater.py   | 66 +++++++++++--------
 1 file changed, 39 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index e60fb0484fa1..05824c9e07d5 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -127,7 +127,7 @@ class LuaEditor(pluginupdate.Editor):
         config: FetchConfig,
         # TODO: implement support for adding/updating individual plugins
         to_update: list[str] | None,
-    ):
+        ):
         if to_update is not None:
             raise NotImplementedError("For now, lua updater doesn't support updating individual packages.")
         _prefetch = generate_pkg_nix
@@ -142,7 +142,15 @@ class LuaEditor(pluginupdate.Editor):
             finally:
                 pass
 
-            self.generate_nix(results, output_file)
+            successful_results = [(plug, nix_expr) for plug, nix_expr, error in results if nix_expr is not None]
+            errors = [(plug, error) for plug, nix_expr, error in results if error is not None]
+
+            self.generate_nix(successful_results, output_file)
+
+            if errors:
+                log.error("The following plugins failed to update:")
+                for plug, error in errors:
+                    log.error("%s: %s", plug.name, error)
 
             redirects = {}
             return redirects
@@ -171,39 +179,43 @@ def generate_pkg_nix(plug: LuaPlugin):
     """
     log.debug("Generating nix expression for %s", plug.name)
 
-    cmd = ["luarocks", "nix"]
+    try:
+        cmd = ["luarocks", "nix"]
 
-    if plug.maintainers:
-        cmd.append(f"--maintainers={plug.maintainers}")
+        if plug.maintainers:
+            cmd.append(f"--maintainers={plug.maintainers}")
 
-    if plug.rockspec != "":
-        if plug.ref or plug.version:
-            msg = "'version' and 'ref' will be ignored as the rockspec is hardcoded for package %s" % plug.name
-            log.warning(msg)
+        if plug.rockspec != "":
+            if plug.ref or plug.version:
+                msg = "'version' and 'ref' will be ignored as the rockspec is hardcoded for package %s" % plug.name
+                log.warning(msg)
 
-        log.debug("Updating from rockspec %s", plug.rockspec)
-        cmd.append(plug.rockspec)
+            log.debug("Updating from rockspec %s", plug.rockspec)
+            cmd.append(plug.rockspec)
 
-    # update the plugin from luarocks
-    else:
-        cmd.append(plug.name)
-        if plug.version and plug.version != "src":
-            cmd.append(plug.version)
+        # update the plugin from luarocks
+        else:
+            cmd.append(plug.name)
+            if plug.version and plug.version != "src":
+                cmd.append(plug.version)
 
-    if plug.server != "src" and plug.server:
-        cmd.append(f"--only-server={plug.server}")
+        if plug.server != "src" and plug.server:
+            cmd.append(f"--only-server={plug.server}")
 
-    if plug.luaversion:
-        cmd.append(f"--lua-version={plug.luaversion}")
-        luaver = plug.luaversion.replace(".", "")
-        if luaver := os.getenv(f"LUA_{luaver}"):
-            cmd.append(f"--lua-dir={luaver}")
+        if plug.luaversion:
+            cmd.append(f"--lua-version={plug.luaversion}")
+            luaver = plug.luaversion.replace(".", "")
+            if luaver := os.getenv(f"LUA_{luaver}"):
+                cmd.append(f"--lua-dir={luaver}")
 
-    log.debug("running %s", " ".join(cmd))
+        log.debug("running %s", " ".join(cmd))
 
-    output = subprocess.check_output(cmd, text=True)
-    output = "callPackage(" + output.strip() + ") {};\n\n"
-    return (plug, output)
+        output = subprocess.check_output(cmd, text=True)
+        output = "callPackage(" + output.strip() + ") {};\n\n"
+        return (plug, output, None)
+    except subprocess.CalledProcessError as e:
+        log.error("Failed to generate nix expression for %s: %s", plug.name, e)
+        return (plug, None, str(e))
 
 
 def main():
