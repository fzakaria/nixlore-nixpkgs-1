From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] envision: add dependency check tests
Date: Mon, 23 Dec 2024 17:44:27 +0000
Message-ID: <367711.patch.b10750e2b6c2@nixpkgs.nixlore.dev>
In-Reply-To: <367711@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711/commits/b10750e2b6c26dd83a592bd3ace81d97b3b01a9a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 18dbd47926c6..53ae61a9e937 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -1,6 +1,9 @@
 {
+  lib,
   buildFHSEnv,
   envision-unwrapped,
+  envision,
+  testers,
 }:
 
 buildFHSEnv {
@@ -84,6 +87,57 @@ buildFHSEnv {
 
   runScript = "envision";
 
+  # TODO: When buildFHSEnv gets finalAttrs support, profiles should be moved into the derivation so it can be overrideAttrs'd
+  passthru.tests =
+    let
+      kebabToPascal = kebab: lib.foldl' (acc: part:
+        acc + lib.substring 0 1 (lib.toUpper part) + lib.substring 1 (lib.stringLength part) part
+      ) "" (lib.splitString "-" kebab);
+      pascalToCamel = pascal: lib.substring 0 1 (lib.toLower pascal) + lib.substring 1 (lib.stringLength pascal) pascal;
+      kebabToCamel = x: pascalToCamel (kebabToPascal x);
+      profiles = [
+        "lighthouse-default"
+        "openhmd-default"
+        "simulated-default"
+        "survive-default"
+        "wmr-default"
+        "wivrn-default"
+      ];
+    in
+    {
+      allProfilesPresent = testers.runCommand {
+        name = "envision-all-profiles-present-test";
+        script = ''
+          export ALL_PROFILES=(${lib.concatStringsSep " " (profiles ++ [ "UUID" ])})
+          export ENVISION_PROFILES=($(envision -l | grep -oP '^\w+(?=:)'))
+
+          # This is dark magic
+          missing_from_array=($(grep -vf <(printf "%s\n" "$'' + ''{ALL_PROFILES[@]}") <(printf "%s\n" "$'' + ''{ENVISION_PROFILES[@]}") || true))
+
+          if [ $'' + ''{#missing_from_array[@]} -gt 0 ]; then
+            echo "Missing profiles: $'' + ''{missing_from_array[@]}"
+            exit 1
+          fi
+
+          touch $out
+        '';
+        nativeBuildInputs = [ envision ];
+      };
+    }
+    // lib.listToAttrs (
+      lib.map (profile: {
+        name = "${kebabToCamel profile}DependenciesMet";
+        value = testers.runCommand {
+          name = "envision-profile-${profile}-dependencies-met-test";
+          script = ''
+            envision -c ${profile}
+            touch $out
+          '';
+          nativeBuildInputs = [ envision ];
+        };
+      }) profiles
+    );
+
   meta = envision-unwrapped.meta // {
     description = "${envision-unwrapped.meta.description} (with build environment)";
   };
