From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] nixos-rebuild-ng: add TRY201 check for ruff
Date: Fri, 29 Nov 2024 20:13:54 +0000
Message-ID: <360215.patch.7a01349f7928@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/7a01349f792840731bbc6e410c118b857dd01e87
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 2 +-
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py | 4 ++--
 pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml           | 2 ++
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 51f2c79e7702..90572f51b1db 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -323,6 +323,6 @@ def main() -> None:
         execute(sys.argv)
     except (Exception, KeyboardInterrupt) as ex:
         if logger.level == logging.DEBUG:
-            raise ex
+            raise
         else:
             sys.exit(str(ex))
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index a64905d7d3bc..2770a5a7d969 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -114,10 +114,10 @@ def run_wrapper(
             errors="surrogateescape",
             **kwargs,
         )
-    except subprocess.CalledProcessError as ex:
+    except subprocess.CalledProcessError:
         if sudo and remote:
             logger.error(
                 "while running command with remote sudo, did you forget to use "
                 + "--ask-sudo-password?"
             )
-        raise ex
+        raise
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
index 0dc662814c33..d773e8888923 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
@@ -43,6 +43,8 @@ extend-select = [
     "I",
     # require `check` argument for `subprocess.run`
     "PLW1510",
+    # check for needless exception names in raise statements
+    "TRY201",
 ]
 
 [tool.ruff.lint.per-file-ignores]
