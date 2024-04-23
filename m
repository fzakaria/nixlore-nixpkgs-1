From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] testers.testVersion: Refactor shell script
Date: Tue, 23 Apr 2024 15:12:59 +0000
Message-ID: <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/701947beb69fab93c44fe0839dcadf0750b288cc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 663215e8f109..509379d2f019 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -72,20 +72,17 @@
         exitCode=$?
         set -e
 
-        if [ $exitCode == ${toString exitCode} ]; then
-          if grep -Fw -- "${version}" - <<< "$output"; then
-            echo "$output" > $out
-          else
-            echo "Version string '${version}' not found!" >&2
-            echo "The output was:" >&2
-            echo "$output" >&2
-            exit 1
-          fi
-        else
-          echo -n ${lib.escapeShellArg command} >&2
-          echo " returned a non-zero exit code." >&2
+        if [ $exitCode -ne ${toString exitCode} ]; then
+          echo "${lib.escapeShellArg command} returned a non-zero exit code." >&2
+          echo "$output" >&2
+          exit 1
+        elif ! grep -Fw -- "${version}" - <<< "$output"; then
+          echo "Version string '${version}' not found!" >&2
+          echo "The output was:" >&2
           echo "$output" >&2
           exit 1
+        else
+          echo "$output" > $out
         fi
       '';
 
