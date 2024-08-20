From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] electron-source: fix update script for electron >=31
Date: Tue, 20 Aug 2024 08:02:15 +0000
Message-ID: <336018.patch.3e0acfe09e3c@nixpkgs.nixlore.dev>
In-Reply-To: <336018@nixpkgs.nixlore.dev>
References: <336018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336018/commits/3e0acfe09e3cdc59617c07f16659260d8bea9c67
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yureka <yuka@yuka.dev>
(cherry picked from commit 2e7a16dd56c4c76e8aa9cc573283033147d1ff8c)
---
 pkgs/development/tools/electron/update.py | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 962ca0e34073..022306a2bacf 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -58,7 +58,7 @@ subprocess.check_call(
         "--out",
         depot_tools_checkout.name,
         "--rev",
-        "7a69b031d58081d51c9e8e89557b343bba8518b1",
+        "452fe3be37f78fbecefa1b4b0d359531bcd70d0d"
     ]
 )
 sys.path.append(depot_tools_checkout.name)
@@ -104,15 +104,15 @@ class Repo:
         )
 
         deps_file = self.get_file("DEPS")
-        evaluated = gclient_eval.Parse(deps_file, filename="DEPS")
+        evaluated = gclient_eval.Parse(deps_file, vars_override=repo_vars, filename="DEPS")
 
-        repo_vars = dict(evaluated["vars"]) | repo_vars
+        repo_vars = dict(evaluated.get("vars", {})) | repo_vars
 
         prefix = f"{path}/" if evaluated.get("use_relative_paths", False) else ""
 
         self.deps = {
             prefix + dep_name: repo_from_dep(dep)
-            for dep_name, dep in evaluated["deps"].items()
+            for dep_name, dep in evaluated.get("deps", {}).items()
             if (
                 gclient_eval.EvaluateCondition(dep["condition"], repo_vars)
                 if "condition" in dep
@@ -467,8 +467,14 @@ def get_electron_info(major_version: str) -> Tuple[str, str, GitHubRepo]:
     electron_repo: GitHubRepo = GitHubRepo("electron", "electron", rev)
     electron_repo.get_deps(
         {
-            f"checkout_{platform}": platform == "linux"
+            **{
+            f"checkout_{platform}": platform == "linux" or platform == "x64" or platform == "arm64" or platform == "arm"
             for platform in ["ios", "chromeos", "android", "mac", "win", "linux"]
+            },
+            **{
+            f"checkout_{arch}": True
+            for arch in ["x64", "arm64", "arm", "x86", "mips", "mips64"]
+            },
         },
         "src/electron",
     )
