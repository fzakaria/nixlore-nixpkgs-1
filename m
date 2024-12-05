From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fixed startup failure for kanidm service. This PR only affects the systemd service postStart script
Date: Thu, 05 Dec 2024 22:17:19 +0000
Message-ID: <362218.patch.977d0ebf4ad7@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218/commits/977d0ebf4ad7a3e20f48e2fd15e03e45fdfda554
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observed behavior: systemd service kanidm quits after 60 seconds.
  One cause/symptom is that the kanidm process receives a SIGTERM+3 signal
  exactly 60 seconds after starting. Which is odd because the
  postStart is designed to quit after 30 seconds if the service
  is not healthy. I wasn't sure what sent that signal, but I determined
  that the service was in fact healthy, and the logic for checking
  whether the kanidm process had started was failing.

Fixes:
- curl was not using system-installed ca certs and failed TLS negotiation.
  Fix: add --cacert parm using tls_certs configuration setting.
  Also, isolated health_check into separate function for clarity.
- the bash variable 'count' for checking time elapsed
  was not incrementing.
  ( `count=$((count++))` reset the value to zero each iteration)
  Fix: allow count to increment
- curl was checking the main service url (http<s>://idm.example.com),
  but there's a recommended health check url that returns "true".
  Fix: append '/status' to the url and verify the output contains "true"
- moved `set -euo pipefail` to after the curl checks because we
  expect curl might fail and handle that condition.

Tested:
- tested on x86_64-linux
- nixos-unstable (as of 2024-12-05)
- kanidm 1.4.3
- kanidm 1.4.4

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 nixos/modules/services/security/kanidm.nix | 24 +++++++++++++---------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index a54471c0b956..b4de4c13fe50 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -183,21 +183,25 @@ let
       '';
 
   postStartScript = pkgs.writeShellScript "post-start" ''
-    set -euo pipefail
+      health_check() {
+      ${getExe pkgs.curl} --silent --max-time 1 --connect-timeout 1 --fail \
+        ${
+          optionalString (!isNull cfg.serverSettings.tls_chain) " --cacert ${cfg.serverSettings.tls_chain} "
+        } \
+        ${optionalString cfg.provision.acceptInvalidCerts "--insecure"} \
+        ${cfg.provision.instanceUrl}/status
+    }
 
-    # Wait for the kanidm server to come online
     count=0
-    while ! ${getExe pkgs.curl} -L --silent --max-time 1 --connect-timeout 1 --fail \
-       ${optionalString cfg.provision.acceptInvalidCerts "--insecure"} \
-       ${cfg.provision.instanceUrl} >/dev/null
-    do
-      sleep 1
-      if [[ "$count" -eq 30 ]]; then
-        echo "Tried for at least 30 seconds, giving up..."
+    while [[ ! "$(health_check)" =~ 'true' ]]; do
+      if [ $((count++)) -ge 15 ]; then
+        echo "Giving up after at least $count seconds ..."
         exit 1
       fi
-      count=$((count++))
+      echo "Waiting for kanidm to start ..."
+      sleep 1
     done
+    set -euo pipefail
 
     ${recoverIdmAdmin}
     ${maybeRecoverAdmin}
