From: "Mitchell Allain" <allain.mitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add return value to runPhase bash function in stdenv
Date: Mon, 29 Jul 2024 00:41:08 +0000
Message-ID: <330751.patch.8e1442adb288@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751/commits/8e1442adb28858e61d893f943f844d0ce688f2e6
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 40bf6554183c..0de3edfc7587 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1624,6 +1624,7 @@ showPhaseFooter() {
 
 
 runPhase() {
+    local status=0
     local curPhase="$*"
     if [[ "$curPhase" = unpackPhase && -n "${dontUnpack:-}" ]]; then return; fi
     if [[ "$curPhase" = patchPhase && -n "${dontPatch:-}" ]]; then return; fi
@@ -1643,6 +1644,11 @@ runPhase() {
     local startTime endTime
     startTime=$(date +"%s")
 
+    # Evaluate the variable named $curPhase if it exists, otherwise the
+    # function named $curPhase. Trap errors in subshell to set error status.
+    trap 'status=1; trap - ERR' ERR
+    eval "set -o errtrace; ${!curPhase:-$curPhase}"
+
     # Evaluate the variable named $curPhase if it exists, otherwise the
     # function named $curPhase.
     eval "${!curPhase:-$curPhase}"
@@ -1657,6 +1663,8 @@ runPhase() {
 
         cd -- "${sourceRoot:-.}"
     fi
+
+    return $status
 }
 
 
