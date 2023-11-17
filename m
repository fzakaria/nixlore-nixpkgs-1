From: "Dave Aitken" <dave.aitken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] generate token for a github app installation
Date: Fri, 17 Nov 2023 11:09:48 +0000
Message-ID: <268091.patch.f1e771b49c2b@nixpkgs.nixlore.dev>
In-Reply-To: <268091@nixpkgs.nixlore.dev>
References: <268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268091/commits/f1e771b49c2b198fe462bb745bbbbbb7317c5966
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../github-runner/options.nix                 | 91 +++++++++++++++----
 .../github-runner/service.nix                 | 46 +++++++++-
 2 files changed, 112 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index f2887c7711b3..1e178e9a1162 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -38,8 +38,55 @@ with lib;
     example = "https://github.com/nixos/nixpkgs";
   };
 
+  githubApp = mkOption {
+    description = lib.mdDoc ''
+      As an alternative to passing a Github token directly via `tokenFile`, you can also pass
+      details for a Github App. This allows you to grant organisation level
+      agent management (creation/deletion of runners, for the `ephemeral` use
+      case) via the more fine grained `organization_self_hosted_runners`
+      permission, rather than needing to pass a PAT for an org-level admin user
+      account.
+
+      If you pass this option, on startup, the service will:
+      - Create a JWT for the Github App
+      - Request an installation token for the Github App (valid for 1 hour).
+      - Use the installation token to register the agent, and get the registration token to pass to the runner itself.
+
+      If this option is passed, `tokenFile` should be omitted, as the token is generated automatically.
+
+      The instructions on this page are useful for setting up the Github App itself correctly: https://nix-community.github.io/srvos/github_actions_runner/
+    '';
+    type = types.nullOr (types.submodule {
+      options = {
+        appId = mkOption {
+          type = types.int;
+          description = lib.mdDoc ''
+            The Github App ID. You can get this from the app settings page.
+          '';
+          example = 123456;
+        };
+
+        installationId = mkOption {
+          type = types.int;
+          description = lib.mdDoc ''
+            The Github App Installation ID. After an app has been 'installed' to an organization, you can get the installation ID from the URL when you click on the app at https://github.com/organizations/YOUR_ORG/settings/installations/.
+          '';
+          example = 12345678;
+        };
+
+        privateKeyFile = mkOption {
+          description = lib.mdDoc ''
+            Required for authorization to make requests to Github on behalf of the app.
+          '';
+          type = types.path;
+          example = "/run/secrets/github-runner/github-app-private-key.pem";
+        };
+      };
+    });
+  };
+
   tokenFile = mkOption {
-    type = types.path;
+    type = types.nullOr types.path;
     description = lib.mdDoc ''
       The full path to a file which contains either
 
@@ -79,25 +126,29 @@ with lib;
       so these are not recommended.
     '';
     example = "/run/secrets/github-runner/nixos.token";
+    default = null;
   };
 
-  name = let
-    # Same pattern as for `networking.hostName`
-    baseType = types.strMatching "^$|^[[:alnum:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
-  in mkOption {
-    type = if includeNameDefault then baseType else types.nullOr baseType;
-    description = lib.mdDoc ''
-      Name of the runner to configure. Defaults to the hostname.
-
-      Changing this option triggers a new runner registration.
-    '';
-    example = "nixos";
-  } // (if includeNameDefault then {
-    default = config.networking.hostName;
-    defaultText = literalExpression "config.networking.hostName";
-  } else {
-    default = null;
-  });
+  name =
+    let
+      # Same pattern as for `networking.hostName`
+      baseType = types.strMatching "^$|^[[:alnum:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
+    in
+    mkOption
+      {
+        type = if includeNameDefault then baseType else types.nullOr baseType;
+        description = lib.mdDoc ''
+          Name of the runner to configure. Defaults to the hostname.
+
+          Changing this option triggers a new runner registration.
+        '';
+        example = "nixos";
+      } // (if includeNameDefault then {
+      default = config.networking.hostName;
+      defaultText = literalExpression "config.networking.hostName";
+    } else {
+      default = null;
+    });
 
   runnerGroup = mkOption {
     type = types.nullOr types.str;
@@ -146,7 +197,7 @@ with lib;
     example = {
       GIT_CONFIG = "/path/to/git/config";
     };
-    default = {};
+    default = { };
   };
 
   serviceOverrides = mkOption {
@@ -158,7 +209,7 @@ with lib;
       ProtectHome = false;
       RestrictAddressFamilies = [ "AF_PACKET" ];
     };
-    default = {};
+    default = { };
   };
 
   package = mkOption {
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index dc08b7b33676..4d8d4e7e3b09 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -44,7 +44,7 @@ in
     gzip
   ]) ++ [
     config.nix.package
-  ] ++ cfg.extraPackages;
+  ] ++ cfg.extraPackages ++ (if (cfg.githubApp != null) then (with pkgs; [ jwt-cli jq curl ]) else [ ]);
 
   serviceConfig = mkMerge [
     {
@@ -79,6 +79,9 @@ in
           newConfigPath = builtins.toFile "${svcName}-config.json" (builtins.toJSON runnerRegistrationConfig);
           currentConfigPath = "$STATE_DIRECTORY/.nixos-current-config.json";
           newConfigTokenPath = "$STATE_DIRECTORY/.new-token";
+          # The .pem file extension is significant here, as `jwt-cli` uses it to detect the key type.
+          privateKeyPath = "$STATE_DIRECTORY/.gh-app-private-key.pem";
+          jwtPath = "$STATE_DIRECTORY/.token.jwt";
           currentConfigTokenPath = "$STATE_DIRECTORY/${currentConfigTokenFilename}";
 
           runnerCredFiles = [
@@ -93,9 +96,35 @@ in
               # Also copy current file to allow for a diff on the next start
               install --mode=600 ${escapeShellArg cfg.tokenFile} "${currentConfigTokenPath}"
             }
+            generate_tokens() {
+              # From https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app
+              install --mode=600 ${escapeShellArg cfg.githubApp.privateKeyFile} "${privateKeyPath}"
+              echo "Generating JWT for Github App based authentication"
+              jwt encode --exp=$((`date +%s` + 60)) --iss ${toString cfg.githubApp.appId} --alg RS256 --secret "@${privateKeyPath}" '{}' > "${jwtPath}"
+              chmod 600 "${jwtPath}"
+              rm "${privateKeyPath}"
+
+              echo "Generating install token for Github App based authentication"
+              curl -s --request POST \
+                --url "https://api.github.com/app/installations/${toString cfg.githubApp.installationId}/access_tokens" \
+                --header "Accept: application/vnd.github+json" \
+                --header "Authorization: Bearer $(cat "${jwtPath}")" \
+                --header "X-GitHub-Api-Version: 2022-11-28" | jq -r .token > "${newConfigTokenPath}"
+
+              chmod 666 "${newConfigTokenPath}"
+              rm "${jwtPath}"
+              echo "Generated."
+
+              # Also copy current file to allow for a diff on the next start
+              install --mode=600 "${newConfigTokenPath}" "${currentConfigTokenPath}"
+            }
             clean_state() {
               find "$STATE_DIRECTORY/" -mindepth 1 -delete
-              copy_tokens
+              if [[ "${optionalString (cfg.githubApp != null) "1"}" ]]; then
+                generate_tokens
+              else
+                copy_tokens
+              fi
             }
             diff_config() {
               changed=0
@@ -123,7 +152,11 @@ in
               diff_config
             else
               # The state directory is entirely empty which indicates a first start
-              copy_tokens
+              if [[ "${optionalString (cfg.githubApp != null) "1"}" ]]; then
+                generate_tokens
+              else
+                copy_tokens
+              fi
             fi
             # Always clean workDir
             find -H "$WORK_DIRECTORY" -mindepth 1 -delete
@@ -191,12 +224,15 @@ in
       StateDirectoryMode = "0700";
       WorkingDirectory = workDir;
 
-      InaccessiblePaths = [
+      InaccessiblePaths = (if (cfg.tokenFile != null) then [
         # Token file path given in the configuration, if visible to the service
         "-${cfg.tokenFile}"
+      ] else [ ]) ++ [
         # Token file in the state directory
         "${stateDir}/${currentConfigTokenFilename}"
-      ];
+      ] ++ (if (cfg.githubApp != null) then [
+        "-${cfg.githubApp.privateKeyFile}"
+      ] else [ ]);
 
       KillSignal = "SIGINT";
 
