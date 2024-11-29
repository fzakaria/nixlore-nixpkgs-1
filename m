From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/41] nixos-rebuild-ng: avoid usage of implementation details in LogFormatter
Date: Fri, 29 Nov 2024 20:14:20 +0000
Message-ID: <360215.patch.6ea9eae476d5@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/6ea9eae476d5f325275aa7b604cf3bccf883c576
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py                |  2 +-
 .../nixos-rebuild-ng/src/nixos_rebuild/utils.py  | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 14236c289709..5b90caf545a2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -391,7 +391,7 @@ def execute(argv: list[str]) -> None:
 
 def main() -> None:
     ch = logging.StreamHandler()
-    ch.setFormatter(LogFormatter("%(levelname)s: %(message)s"))
+    ch.setFormatter(LogFormatter())
     logger.addHandler(ch)
 
     try:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
index dc8d899ab056..cd89435f2d4f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
@@ -5,17 +5,17 @@ Args: TypeAlias = bool | str | list[str] | int | None
 
 
 class LogFormatter(logging.Formatter):
+    formatters = {
+        logging.INFO: logging.Formatter("%(message)s"),
+        logging.DEBUG: logging.Formatter("%(levelname)s: %(name)s: %(message)s"),
+        "DEFAULT": logging.Formatter("%(levelname)s: %(message)s"),
+    }
+
     @override
     def format(self, record: logging.LogRecord) -> str:
         record.levelname = record.levelname.lower()
-        match record.levelno:
-            case logging.INFO:
-                self._style._fmt = "%(message)s"
-            case logging.DEBUG:
-                self._style._fmt = "%(levelname)s: %(name)s: %(message)s"
-            case _:
-                self._style._fmt = "%(levelname)s: %(message)s"
-        return super().format(record)
+        formatter = self.formatters.get(record.levelno, self.formatters["DEFAULT"])
+        return formatter.format(record)
 
 
 def dict_to_flags(d: dict[str, Args]) -> list[str]:
