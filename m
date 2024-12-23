From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] envision: nixfmt
Date: Mon, 23 Dec 2024 17:44:29 +0000
Message-ID: <367711.patch.b9d59c4515ea@nixpkgs.nixlore.dev>
In-Reply-To: <367711@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711/commits/b9d59c4515ea7cd4595d342c9d87877b544e6dbd
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 42 ++++++++++++++++++----------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index a09c6c42423e..ca1b45ebc3b3 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -106,10 +106,13 @@ buildFHSEnv {
   # TODO: When buildFHSEnv gets finalAttrs support, profiles should be moved into the derivation so it can be overrideAttrs'd
   passthru.tests =
     let
-      kebabToPascal = kebab: lib.foldl' (acc: part:
-        acc + lib.substring 0 1 (lib.toUpper part) + lib.substring 1 (lib.stringLength part) part
-      ) "" (lib.splitString "-" kebab);
-      pascalToCamel = pascal: lib.substring 0 1 (lib.toLower pascal) + lib.substring 1 (lib.stringLength pascal) pascal;
+      kebabToPascal =
+        kebab:
+        lib.foldl' (
+          acc: part: acc + lib.substring 0 1 (lib.toUpper part) + lib.substring 1 (lib.stringLength part) part
+        ) "" (lib.splitString "-" kebab);
+      pascalToCamel =
+        pascal: lib.substring 0 1 (lib.toLower pascal) + lib.substring 1 (lib.stringLength pascal) pascal;
       kebabToCamel = x: pascalToCamel (kebabToPascal x);
       profiles = [
         "lighthouse-default"
@@ -123,20 +126,29 @@ buildFHSEnv {
     {
       allProfilesPresent = testers.runCommand {
         name = "envision-all-profiles-present-test";
-        script = ''
-          export ALL_PROFILES=(${lib.concatStringsSep " " (profiles ++ [ "UUID" ])})
-          export ENVISION_PROFILES=($(envision -l | grep -oP '^\w+(?=:)'))
+        # TODO: Is there a better way to escape ${}?
+        script =
+          ''
+            export ALL_PROFILES=(${lib.concatStringsSep " " (profiles ++ [ "UUID" ])})
+            export ENVISION_PROFILES=($(envision -l | grep -oP '^\w+(?=:)'))
 
-          # This is dark magic
-          missing_from_array=($(grep -vf <(printf "%s\n" "$'' + ''{ALL_PROFILES[@]}") <(printf "%s\n" "$'' + ''{ENVISION_PROFILES[@]}") || true))
+            # This is dark magic
+            missing_from_array=($(grep -vf <(printf "%s\n" "$''
+          + ''{ALL_PROFILES[@]}") <(printf "%s\n" "$''
+          + ''
+            {ENVISION_PROFILES[@]}") || true))
 
-          if [ $'' + ''{#missing_from_array[@]} -gt 0 ]; then
-            echo "Missing profiles: $'' + ''{missing_from_array[@]}"
-            exit 1
-          fi
+                      if [ $''
+          + ''
+            {#missing_from_array[@]} -gt 0 ]; then
+                        echo "Missing profiles: $''
+          + ''
+            {missing_from_array[@]}"
+                        exit 1
+                      fi
 
-          touch $out
-        '';
+                      touch $out
+          '';
         nativeBuildInputs = [ envision ];
       };
     }
