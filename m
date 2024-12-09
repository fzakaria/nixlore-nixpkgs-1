From: "Mitchell Allain" <allain.mitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Modify runPhase to invoke phase function in subshell with errexit option and return status
Date: Mon, 09 Dec 2024 00:48:22 +0000
Message-ID: <363423.patch.a59191340456@nixpkgs.nixlore.dev>
In-Reply-To: <363423@nixpkgs.nixlore.dev>
References: <363423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363423/commits/a591913404563260833721fae7aa80689bc073ff
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 79997237482f..982aa4bc1c0b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1712,8 +1712,14 @@ runPhase() {
     startTime=$(date +"%s")
 
     # Evaluate the variable named $curPhase if it exists, otherwise the
-    # function named $curPhase.
-    eval "${!curPhase:-$curPhase}"
+    # function named $curPhase. Create a subshell with the errexit option so
+    # that invoking this function in the devshell behaves similarly to building
+    # the derivation (which uses the -e option).
+    (
+        set -e
+        eval "${!curPhase:-$curPhase}"
+    )
+    local status=$?
 
     endTime=$(date +"%s")
 
@@ -1725,6 +1731,7 @@ runPhase() {
 
         cd -- "${sourceRoot:-.}"
     fi
+    return $status
 }
 
 
