From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] azure-cli.extensions-tool: workaround for commit authorship bug in gitpython
Date: Sat, 02 Nov 2024 11:36:12 +0000
Message-ID: <353094.patch.5139634ead71@nixpkgs.nixlore.dev>
In-Reply-To: <353094@nixpkgs.nixlore.dev>
References: <353094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353094/commits/5139634ead71d83baa899c2f04426e8ddc9e1543
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-tool.py | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-tool.py b/pkgs/by-name/az/azure-cli/extensions-tool.py
index e6c9a332896f..8a9d6559e32a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-tool.py
+++ b/pkgs/by-name/az/azure-cli/extensions-tool.py
@@ -113,11 +113,11 @@ def _convert_hash_digest_from_hex_to_b64_sri(s: str) -> str:
     return f"sha256-{base64.b64encode(b).decode('utf-8')}"
 
 
-def _commit(repo: git.Repo, message: str, files: List[Path]) -> None:
+def _commit(repo: git.Repo, message: str, files: List[Path], actor: git.Actor) -> None:
     repo.index.add([str(f.resolve()) for f in files])
     if repo.index.diff("HEAD"):
         logger.info(f'committing to nixpkgs "{message}"')
-        repo.index.commit(message)
+        repo.index.commit(message, author=actor, committer=actor)
     else:
         logger.warning("no changes in working tree to commit")
 
@@ -248,6 +248,10 @@ def main() -> None:
     args = parser.parse_args()
 
     repo = git.Repo(Path(".").resolve(), search_parent_directories=True)
+    # Workaround for https://github.com/gitpython-developers/GitPython/issues/1923
+    author = repo.config_reader().get_value("user", "name").lstrip('"').rstrip('"')
+    email = repo.config_reader().get_value("user", "email").lstrip('"').rstrip('"')
+    actor = git.Actor(author, email)
 
     index = get_extension_index(args.cache_dir)
     assert index["formatVersion"] == "1"  # only support formatVersion 1
@@ -293,7 +297,7 @@ def main() -> None:
         commit_msg = f"azure-cli-extensions.{ext.pname}: init at {ext.version}"
         _write_extension_set(extension_file, extensions_local)
         if args.commit:
-            _commit(repo, commit_msg, [extension_file])
+            _commit(repo, commit_msg, [extension_file], actor)
 
     for prev, new in updated:
         extensions_local.remove(prev)
@@ -303,7 +307,7 @@ def main() -> None:
         )
         _write_extension_set(extension_file, extensions_local)
         if args.commit:
-            _commit(repo, commit_msg, [extension_file])
+            _commit(repo, commit_msg, [extension_file], actor)
 
     for ext in removed:
         extensions_local.remove(ext)
@@ -312,7 +316,7 @@ def main() -> None:
         commit_msg = f"azure-cli-extensions.{ext.pname}: remove"
         _write_extension_set(extension_file, extensions_local)
         if args.commit:
-            _commit(repo, commit_msg, [extension_file])
+            _commit(repo, commit_msg, [extension_file], actor)
 
 
 if __name__ == "__main__":
