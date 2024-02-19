From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wordpress: prefer 'umask' over 'chmod'
Date: Mon, 19 Feb 2024 19:46:33 +0000
Message-ID: <290018.patch.0e4d7c352cfa@nixpkgs.nixlore.dev>
In-Reply-To: <290018@nixpkgs.nixlore.dev>
References: <290018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290018/commits/0e4d7c352cfafae5e4dfbf7caab152a31bc5b1de
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 2f7306309d69..3304b4ae410b 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -91,13 +91,11 @@ let
     # The match in this line is not a typo, see https://github.com/NixOS/nixpkgs/pull/124839
     grep -q "LOOGGED_IN_KEY" "${hostStateDir}/secret-keys.php" && rm "${hostStateDir}/secret-keys.php"
     if ! test -e "${hostStateDir}/secret-keys.php"; then
-      umask 0177
-      echo "<?php" >> "${hostStateDir}/secret-keys.php"
-      ${concatMapStringsSep "\n" (var: ''
-        echo "define('${var}', '`tr -dc a-zA-Z0-9 </dev/urandom | head -c 64`');" >> "${hostStateDir}/secret-keys.php"
-      '') secretsVars}
-      echo "?>" >> "${hostStateDir}/secret-keys.php"
-      chmod 440 "${hostStateDir}/secret-keys.php"
+      install -m 0440 /dev/stdin "${hostStateDir}/secret-keys.php" << EOF
+    <?php
+    ${concatMapStringsSep "\n" (var: ''define('${var}', "$(tr -dc a-zA-Z0-9 </dev/urandom | head -c 64)");'') secretsVars}
+    ?>
+    EOF
     fi
   '';
 
@@ -468,6 +466,7 @@ in
             Type = "oneshot";
             User = user;
             Group = webserver.group;
+            UMask = "0117";
           };
       })) eachSite)
 
