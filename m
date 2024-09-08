From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security/acme: shellcheck fixes
Date: Sun, 08 Sep 2024 10:30:26 +0000
Message-ID: <340491.patch.22794b93e000@nixpkgs.nixlore.dev>
In-Reply-To: <340491@nixpkgs.nixlore.dev>
References: <340491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340491/commits/22794b93e000f636ed2cd91df5f9ffba53ae5fcd
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 21f1ea50d7f2..f7774e685f7e 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -166,7 +166,7 @@ let
     # ensure all required lock files exist, but none more
     script = ''
       GLOBIGNORE="${lib.concatStringsSep ":" concurrencyLockfiles}"
-      rm -f *
+      rm -f -- *
       unset GLOBIGNORE
 
       xargs touch <<< "${toString concurrencyLockfiles}"
@@ -323,11 +323,11 @@ let
         cat key.pem fullchain.pem > full.pem
 
         # Group might change between runs, re-apply it
-        chown '${user}:${data.group}' *
+        chown '${user}:${data.group}' -- *
 
         # Default permissions make the files unreadable by group + anon
         # Need to be readable by group
-        chmod 640 *
+        chmod 640 -- *
       '';
     };
 
@@ -410,7 +410,7 @@ let
 
           expiration_line="$(
             set -euxo pipefail
-            openssl x509 -noout -enddate <$pem \
+            openssl x509 -noout -enddate <"$pem" \
                   | grep notAfter \
                   | sed -e 's/^notAfter=//'
           )"
@@ -418,8 +418,8 @@ let
 
           expiration_date="$(date -d "$expiration_line" +%s)"
           now="$(date +%s)"
-          expiration_s=$[expiration_date - now]
-          expiration_days=$[expiration_s / (3600 * 24)]   # rounds down
+          expiration_s=$((expiration_date - now))
+          expiration_days=$((expiration_s / (3600 * 24)))   # rounds down
 
           [[ $expiration_days -gt ${toString data.validMinDays} ]]
         }
@@ -441,7 +441,7 @@ let
         # Check if we can renew.
         # We can only renew if the list of domains has not changed.
         # We also need an account key. Avoids #190493
-        if cmp -s domainhash.txt certificates/domainhash.txt && [ -e 'certificates/${keyName}.key' -a -e 'certificates/${keyName}.crt' -a -n "$(find accounts -name '${data.email}.key')" ]; then
+        if cmp -s domainhash.txt certificates/domainhash.txt && [ -e 'certificates/${keyName}.key' ] && [ -e 'certificates/${keyName}.crt' ] && [ -n "$(find accounts -name '${data.email}.key')" ]; then
 
           # Even if a cert is not expired, it may be revoked by the CA.
           # Try to renew, and silently fail if the cert is not expired.
