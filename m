From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN
Date: Sat, 10 May 2025 18:20:43 +0000
Message-ID: <405955.patch.9831a2b6c3a4@nixpkgs.nixlore.dev>
In-Reply-To: <405955@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955/commits/9831a2b6c3a4e5415f8b3ef940a1d405050f8b18
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should use the standard token variable that github and the rest of the
codebase uses.
---
 doc/languages-frameworks/vim.section.md             | 2 +-
 maintainers/scripts/pluginupdate-py/pluginupdate.py | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index f42995d94693..9c8c3faaecf0 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -177,7 +177,7 @@ Finally, there are some plugins that are also packaged in nodePackages because t
 Run the update script with a GitHub API token that has at least `public_repo` access. Running the script without the token is likely to result in rate-limiting (429 errors). For steps on creating an API token, please refer to [GitHub's token documentation](https://docs.github.com/en/free-pro-team@latest/github/authenticating-to-github/creating-a-personal-access-token).
 
 ```sh
-nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken' # or set GITHUB_API_TOKEN environment variable
+nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken' # or set GITHUB_TOKEN environment variable
 ```
 
 Alternatively, set the number of processes to a lower count to avoid rate-limiting.
diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
index 2f55c1359de7..060f7015de23 100644
--- a/maintainers/scripts/pluginupdate-py/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate-py/pluginupdate.py
@@ -615,9 +615,9 @@ class Editor:
             "--github-token",
             "-t",
             type=str,
-            default=os.getenv("GITHUB_API_TOKEN"),
+            default=os.getenv("GITHUB_TOKEN"),
             help="""Allows to set --proc to higher values.
-            Uses GITHUB_API_TOKEN environment variables as the default value.""",
+            Uses GITHUB_TOKEN environment variables as the default value.""",
         )
         common.add_argument(
             "--no-commit",
