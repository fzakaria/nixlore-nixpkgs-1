From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos-rebuild-ng: exit with the error code of the process when CalledProcessError
Date: Mon, 16 Dec 2024 12:55:34 +0000
Message-ID: <365592.patch.b91be5b0e07a@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592/commits/b91be5b0e07ab9190b8c8def179694ab6f84c438
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 979f83b3a4d0..f99dadd1d319 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -485,6 +485,15 @@ def main() -> None:
 
     try:
         execute(sys.argv)
+    except CalledProcessError as ex:
+        if logger.level == logging.DEBUG:
+            import traceback
+
+            traceback.print_exc()
+        else:
+            print(str(ex), file=sys.stderr)
+        # Exit with the error code of the process that failed
+        sys.exit(ex.returncode)
     except (Exception, KeyboardInterrupt) as ex:
         if logger.level == logging.DEBUG:
             raise
