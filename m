From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos-rebuild-ng: require type annotations
Date: Fri, 07 Feb 2025 02:03:21 +0000
Message-ID: <379975.patch.34976988fae1@nixpkgs.nixlore.dev>
In-Reply-To: <379975@nixpkgs.nixlore.dev>
References: <379975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379975/commits/34976988fae193de3735d7217455930c23b2574a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py | 2 +-
 pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml         | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 90ab6d27f41b..7f0183d7c381 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -14,7 +14,7 @@ type ImageVariants = dict[str, str]
 class NRError(Exception):
     "nixos-rebuild general error."
 
-    def __init__(self, message: str):
+    def __init__(self, message: str) -> None:
         self.message = message
 
     @override
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
index ce82542ad0ce..5b7751519b37 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
@@ -39,6 +39,8 @@ ignore_missing_imports = true
 
 [tool.ruff.lint]
 extend-select = [
+    # Enforce type annotations
+    "ANN",
     # don't shadow built-in names
     "A",
     # Better list/set/dict comprehensions
@@ -58,6 +60,10 @@ extend-select = [
     # check for needless exception names in raise statements
     "TRY201",
 ]
+ignore = [
+    # allow Any type
+   "ANN401"
+]
 
 [tool.ruff.lint.per-file-ignores]
 "tests/" = ["FA102"]
