From: "Mitchell Allain" <allain.mitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change from status to retval
Date: Mon, 29 Jul 2024 00:41:09 +0000
Message-ID: <330751.patch.e93ca9b43cf5@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751/commits/e93ca9b43cf5aa4e58c9557f561f7dbafbabe893
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0de3edfc7587..9043b3c710ad 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1624,7 +1624,7 @@ showPhaseFooter() {
 
 
 runPhase() {
-    local status=0
+    local retval=0
     local curPhase="$*"
     if [[ "$curPhase" = unpackPhase && -n "${dontUnpack:-}" ]]; then return; fi
     if [[ "$curPhase" = patchPhase && -n "${dontPatch:-}" ]]; then return; fi
@@ -1645,14 +1645,10 @@ runPhase() {
     startTime=$(date +"%s")
 
     # Evaluate the variable named $curPhase if it exists, otherwise the
-    # function named $curPhase. Trap errors in subshell to set error status.
-    trap 'status=1; trap - ERR' ERR
+    # function named $curPhase. Trap errors in subshell to set non-zero retval.
+    trap 'retval=1; trap - ERR' ERR
     eval "set -o errtrace; ${!curPhase:-$curPhase}"
 
-    # Evaluate the variable named $curPhase if it exists, otherwise the
-    # function named $curPhase.
-    eval "${!curPhase:-$curPhase}"
-
     endTime=$(date +"%s")
 
     showPhaseFooter "$curPhase" "$startTime" "$endTime"
@@ -1664,7 +1660,7 @@ runPhase() {
         cd -- "${sourceRoot:-.}"
     fi
 
-    return $status
+    return $retval
 }
 
 
