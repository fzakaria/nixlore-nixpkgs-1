From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python: create `HOME`, add `$out/bin` path to PATH env. variable
Date: Wed, 18 Dec 2024 11:46:04 +0000
Message-ID: <366122.patch.1ef22ad18905@nixpkgs.nixlore.dev>
In-Reply-To: <366122@nixpkgs.nixlore.dev>
References: <366122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366122/commits/1ef22ad18905da4b51b350f093cd50d51df0cf3b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh         | 7 +++++++
 .../interpreters/python/hooks/unittest-check-hook.sh       | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index b542398a92b0..e4a13f63c926 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -8,6 +8,13 @@ function pytestCheckPhase() {
     echo "Executing pytestCheckPhase"
     runHook preCheck
 
+    export HOME=$(mktemp -d)
+
+    # If the path $out/bin exists, add it to the PATH environment variable
+    if [ -d "$out/bin" ]; then
+        export PATH="$out/bin${PATH:+:}$PATH"
+    fi
+
     # Compose arguments
     args=" -m pytest"
     if [ -n "$disabledTests" ]; then
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 64ecb13cbc71..e3573be2c9db 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -5,6 +5,13 @@ unittestCheckPhase() {
     echo "Executing unittestCheckPhase"
     runHook preCheck
 
+    export HOME=$(mktemp -d)
+
+    # If the path $out/bin exists, add it to the PATH environment variable
+    if [ -d "$out/bin" ]; then
+        export PATH="$out/bin${PATH:+:}$PATH"
+    fi
+
     eval "@pythonCheckInterpreter@ -m unittest discover $unittestFlagsArray"
 
     runHook postCheck
