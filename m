From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prev: apply fixes from code review
Date: Tue, 20 Feb 2024 01:08:18 +0000
Message-ID: <290081.patch.9aef09586ea2@nixpkgs.nixlore.dev>
In-Reply-To: <290081@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081/commits/9aef09586ea26be9d2cf8bfa0564539ddcbe0129
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following review comments:
- https://github.com/NixOS/nixpkgs/pull/290081/files/eb28e5e72ef912629ded3e265f7344ca21d115b9#r1501466125
- https://github.com/NixOS/nixpkgs/pull/290081/files/eb28e5e72ef912629ded3e265f7344ca21d115b9#r1501466232

This will be squashed into the previous commit pending review.
---
 pkgs/stdenv/generic/setup.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index cafc1abcda93..f6fde45aee65 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -71,13 +71,13 @@ _logHook() {
         else
             while IFS= read -r hookExprLine; do
                 # These lines often have indentation,
-                # so let's removing leading whitespace.
+                # so let's remove leading whitespace.
                 hookExprLine="${hookExprLine#"${hookExprLine%%[![:space:]]*}"}"
                 # If this line wasn't entirely whitespace,
                 # then add it to our output.
-                 if [[ -n "$hookExprLine" ]]; then
-                     exprToOutput+="$hookExprLine\\n "
-                 fi
+                if [[ -n "$hookExprLine" ]]; then
+                    exprToOutput+="$hookExprLine\\n "
+                fi
             done <<< "$hookExpr"
 
             # And then remove the final, unnecessary, \n
