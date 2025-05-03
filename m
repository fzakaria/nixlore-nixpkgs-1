From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytestCheckHook: fix Bash heredoc EOF outside subshell
Date: Sat, 03 May 2025 17:49:34 +0000
Message-ID: <403973.patch.63dea02c931d@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973/commits/63dea02c931d188242fd27e2b175235938188a70
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the unterminated here document of the pytest-check-hook.sh
error mesage by moving the EOF of the here document
between the parenthesis of the process substitution.
---
 .../development/interpreters/python/hooks/pytest-check-hook.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index bbdc066d48b2..ab4381b0e272 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -38,7 +38,7 @@ function pytestCheckPhase() {
         else
             # The `|| kill "$$"` trick propagates the errors from the process substitutiton subshell,
             # which is suggested by a StackOverflow answer: https://unix.stackexchange.com/a/217643
-            readarray -t -O"${#flagsArray[@]}" flagsArray < <(@pythonCheckInterpreter@ - "$path" <<EOF || kill "$$")
+            readarray -t -O"${#flagsArray[@]}" flagsArray < <(@pythonCheckInterpreter@ - "$path" <<EOF || kill "$$"
 import glob
 import sys
 path_glob=sys.argv[1]
@@ -50,6 +50,7 @@ if not len(path_expanded):
 for path in path_expanded:
     print(path)
 EOF
+            )
         fi
     done
 
