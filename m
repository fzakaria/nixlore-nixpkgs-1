From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytestCheckHook: hide -m pytest from displayed test flags
Date: Sun, 15 Jun 2025 22:45:32 +0000
Message-ID: <417079.patch.ebfc465da19d@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079/commits/ebfc465da19dfd7ea81e8a5b43a0655c6fbf326e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 84643a3b50ca..75e4ae3ceebf 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -25,7 +25,7 @@ function pytestCheckPhase() {
     runHook preCheck
 
     # Compose arguments
-    local -a flagsArray=(-m pytest)
+    local -a flagsArray=()
 
     local -a _pathsArray
     local path
@@ -88,7 +88,7 @@ EOF
 
     concatTo flagsArray pytestFlags
     echoCmd 'pytest flags' "${flagsArray[@]}"
-    @pythonCheckInterpreter@ "${flagsArray[@]}"
+    @pythonCheckInterpreter@ -m pytest "${flagsArray[@]}"
 
     runHook postCheck
     echo "Finished executing pytestCheckPhase"
