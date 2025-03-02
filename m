From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytestCheckHook: fix disabledTestPaths glob matching assertion
Date: Sun, 02 Mar 2025 22:17:34 +0000
Message-ID: <386491.patch.2e512e7cf7d9@nixpkgs.nixlore.dev>
In-Reply-To: <386491@nixpkgs.nixlore.dev>
References: <386491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386491/commits/2e512e7cf7d95f8a0249c8e4fc3ede0720a719e0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors in Bash's process substitution doesn't get propagated outside.

Replace the process substitution with Python's `-` as /dev/stdin and
Bash's heredoc stdin redirection.
---
 .../development/interpreters/python/hooks/pytest-check-hook.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 855c770e31b1..ff95f73ba20c 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -18,7 +18,7 @@ function pytestCheckPhase() {
     concatTo _pathsArray disabledTestPaths
     for path in "${_pathsArray[@]}"; do
         # Check if every path glob matches at least one path
-        @pythonCheckInterpreter@ <(cat <<EOF
+        @pythonCheckInterpreter@ - "$path" <<EOF
 import glob
 import sys
 path_glob=sys.argv[1]
@@ -27,7 +27,6 @@ if not len(path_glob):
 if next(glob.iglob(path_glob), None) is None:
     sys.exit('Disabled tests path glob "{}" does not match any paths. Aborting'.format(path_glob))
 EOF
-        ) "$path"
         flagsArray+=("--ignore-glob=$path")
     done
 
