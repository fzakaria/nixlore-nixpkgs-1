From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "stdenv: `runPhase` returns status"
Date: Wed, 04 Dec 2024 01:19:31 +0000
Message-ID: <361619.patch.41d4a66bba68@nixpkgs.nixlore.dev>
In-Reply-To: <361619@nixpkgs.nixlore.dev>
References: <361619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361619/commits/41d4a66bba6843f060c41f385fd00f8e89eda0ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 830f5fc321c1..79997237482f 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1694,7 +1694,6 @@ showPhaseFooter() {
 
 
 runPhase() {
-    local retval=0
     local curPhase="$*"
     if [[ "$curPhase" = unpackPhase && -n "${dontUnpack:-}" ]]; then return; fi
     if [[ "$curPhase" = patchPhase && -n "${dontPatch:-}" ]]; then return; fi
@@ -1713,9 +1712,8 @@ runPhase() {
     startTime=$(date +"%s")
 
     # Evaluate the variable named $curPhase if it exists, otherwise the
-    # function named $curPhase. Trap errors in subshell to set non-zero retval.
-    trap 'retval=1; trap - ERR' ERR
-    eval "set -o errtrace; ${!curPhase:-$curPhase}"
+    # function named $curPhase.
+    eval "${!curPhase:-$curPhase}"
 
     endTime=$(date +"%s")
 
@@ -1727,8 +1725,6 @@ runPhase() {
 
         cd -- "${sourceRoot:-.}"
     fi
-
-    return $retval
 }
 
 
