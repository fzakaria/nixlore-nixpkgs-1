From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytestCheckHook: format with shfmt
Date: Sat, 03 May 2025 17:49:35 +0000
Message-ID: <403973.patch.842f12f8ff17@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973/commits/842f12f8ff17df159821de01a2352709d6dc358e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/hooks/pytest-check-hook.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index ab4381b0e272..84643a3b50ca 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -38,7 +38,8 @@ function pytestCheckPhase() {
         else
             # The `|| kill "$$"` trick propagates the errors from the process substitutiton subshell,
             # which is suggested by a StackOverflow answer: https://unix.stackexchange.com/a/217643
-            readarray -t -O"${#flagsArray[@]}" flagsArray < <(@pythonCheckInterpreter@ - "$path" <<EOF || kill "$$"
+            readarray -t -O"${#flagsArray[@]}" flagsArray < <(
+                @pythonCheckInterpreter@ - "$path" <<EOF || kill "$$"
 import glob
 import sys
 path_glob=sys.argv[1]
