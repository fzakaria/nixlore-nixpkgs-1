From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yaziPlugins/update: allow updating different default branches
Date: Fri, 09 May 2025 15:39:10 +0000
Message-ID: <405625.patch.33cb12cd4534@nixpkgs.nixlore.dev>
In-Reply-To: <405625@nixpkgs.nixlore.dev>
References: <405625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405625/commits/33cb12cd4534f019ed895fca79d4f246a1f525a4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some plugins will not use the `main` default branch and the script would
bomb out on that. Support fetching the default branch.
---
 pkgs/by-name/ya/yazi/plugins/update.py | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/update.py b/pkgs/by-name/ya/yazi/plugins/update.py
index 510d2e867a0a..4ad6135906c7 100755
--- a/pkgs/by-name/ya/yazi/plugins/update.py
+++ b/pkgs/by-name/ya/yazi/plugins/update.py
@@ -49,10 +49,25 @@ def get_github_headers() -> Dict[str, str]:
     return headers
 
 
+def get_default_branch(owner: str, repo: str, headers: Dict[str, str]) -> str:
+    """Get the default branch name for a GitHub repository"""
+    api_url = f"https://api.github.com/repos/{owner}/{repo}"
+
+    try:
+        response = requests.get(api_url, headers=headers)
+        response.raise_for_status()
+        repo_data = response.json()
+        return repo_data["default_branch"]
+    except requests.RequestException as e:
+        print(f"Error fetching repository data: {e}")
+        print("Falling back to 'main' as default branch")
+        return "main"
+
 def fetch_plugin_content(owner: str, repo: str, plugin_pname: str, headers: Dict[str, str]) -> str:
     """Fetch the plugin's main.lua content from GitHub"""
+    default_branch = get_default_branch(owner, repo, headers)
     plugin_path = f"{plugin_pname}/" if owner == "yazi-rs" else ""
-    main_lua_url = f"https://raw.githubusercontent.com/{owner}/{repo}/main/{plugin_path}main.lua"
+    main_lua_url = f"https://raw.githubusercontent.com/{owner}/{repo}/{default_branch}/{plugin_path}main.lua"
 
     try:
         response = requests.get(main_lua_url, headers=headers)
@@ -81,12 +96,14 @@ def check_version_compatibility(plugin_content: str, plugin_name: str, yazi_vers
 
 def get_latest_commit(owner: str, repo: str, plugin_pname: str, headers: Dict[str, str]) -> Tuple[str, str]:
     """Get the latest commit hash and date for the plugin"""
+    default_branch = get_default_branch(owner, repo, headers)
+
     if owner == "yazi-rs":
         # For official plugins, get commit info for the specific plugin file
         api_url = f"https://api.github.com/repos/{owner}/{repo}/commits?path={plugin_pname}/main.lua&per_page=1"
     else:
-        # For third-party plugins, get latest commit on main branch
-        api_url = f"https://api.github.com/repos/{owner}/{repo}/commits/main"
+        # For third-party plugins, get latest commit on default branch
+        api_url = f"https://api.github.com/repos/{owner}/{repo}/commits/{default_branch}"
 
     try:
         response = requests.get(api_url, headers=headers)
