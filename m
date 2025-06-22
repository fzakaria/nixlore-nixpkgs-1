From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloudPackages: Automatically translate licenses from appinfo/info.xml
Date: Sun, 22 Jun 2025 10:11:28 +0000
Message-ID: <418955.patch.3022e42e1aed@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955/commits/3022e42e1aeddecbd0e5c403e87be4ad5c3c9466
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchnextcloudapp/default.nix             |  6 ++-
 pkgs/servers/nextcloud/packages/README.md     | 24 +++------
 pkgs/servers/nextcloud/packages/default.nix   | 24 ++++++++-
 .../nextcloud-app-license-overrides.json      | 52 +++++++++++++++++++
 .../nextcloud/packages/nextcloud-apps.json    | 52 -------------------
 5 files changed, 85 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/servers/nextcloud/packages/nextcloud-app-license-overrides.json
 delete mode 100644 pkgs/servers/nextcloud/packages/nextcloud-apps.json

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index 31f35c0568d3..e333a9d65182 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -26,7 +26,11 @@ applyPatches (
       inherit url hash sha256;
       meta =
         {
-          license = lib.licenses.${license};
+          license =
+            if (builtins.isString license) then
+              lib.licenses.${license}
+            else
+              map (license: lib.licenses.${license}) license;
           longDescription = description;
           inherit homepage maintainers teams;
         }
diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 93d1436b25b2..4daa721f47d9 100644
--- a/pkgs/servers/nextcloud/packages/README.md
+++ b/pkgs/servers/nextcloud/packages/README.md
@@ -8,26 +8,14 @@ To regenerate the nixpkgs nextcloudPackages set, run:
 
 After that you can commit and submit the changes in a pull request.
 
-## Adding apps
+## Overriding app licenses
 
-**Before adding an app and making a pull request to nixpkgs, please first update as described above in a separate commit.**
+The `appinfo/info.xml` file in each app specifies a license, however in the past it used ambiguous identifiers, which do not map to exactly one SPDX identifier each.
+For example `agpl` could mean either `AGPL-3.0-only` or `AGPL-3.0-or-later`, but there is no reliable way to determine it automatically, so the `-only` variant is chosen as a safe fallback which is also compatible with the `-or-later` variant.
+Since Nextcloud 31 app maintainers can use SPDX identifiers, which is strongly preferred.
 
-To extend the nextcloudPackages set, add a new line to the corresponding json
-file with the id of the app:
-
-- `nextcloud-apps.json` for apps
-
-The app must be available in the official
-[Nextcloud app store](https://apps.nextcloud.com).
-https://apps.nextcloud.com. The id corresponds to the last part in the app url,
-for example `breezedark` for the app with the url
-`https://apps.nextcloud.com/apps/breezedark`.
-
-Then regenerate the nixpkgs nextcloudPackages set by running:
-
-```
-./generate.sh
-```
+If you are not happy with this fallback approach for a specific app, please open an issue/pull request in the source repository to clarify the license and switch to an SPDX identifier.
+If that doesn't work for an app (e.g. unresponsive maintainers), you can override the license in `nextcloud-app-license-overrides.json`, but the license has to be clarified nonetheless.
 
 **Make sure that in this update, only the app added to `nextcloud-apps.json` gets updated.**
 
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 9e85f589370d..77a9e23db00e 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -19,8 +19,24 @@ let
       generatedJson = {
         inherit apps;
       };
-      appBaseDefs = builtins.fromJSON (builtins.readFile ./nextcloud-apps.json);
+      licenseOverrides = builtins.fromJSON (builtins.readFile ./nextcloud-app-license-overrides.json);
+      # Based on https://github.com/nextcloud/appstore/blob/894e050238abcf4ca5a0d5b037762564a4878b29/nextcloudappstore/api/v1/release/info.xsd#L374
+      licenseMappings = {
+        "AGPL-3.0-only" = lib.licenses.agpl3Only;
+        "AGPL-3.0-or-later" = lib.licenses.agpl3Plus;
+        "Apache-2.0" = lib.licenses.asl20;
+        "GPL-3.0-only" = lib.licenses.gpl3Only;
+        "GPL-3.0-or-later" = lib.licenses.gpl3Plus;
+        "MIT" = lib.licenses.mit;
+        "MPL-2.0" = lib.licenses.mpl20;
 
+        # Deprecated non-SPDX identifiers
+        "agpl" = lib.licenses.agpl3Only; # AGPL-3.0-only is a safe fallback for AGPL-3.0-or-later
+        "mit" = lib.licenses.mit;
+        "mpl" = lib.licenses.mpl20; # The only SPDX MPL version allowed is 2.0, so this means 2.0 as well
+        "apache" = lib.licenses.asl20;
+        "gpl3" = lib.licenses.gpl3Only; # GPL-3.0-only is a safe fallback for GPL-3.0-or-later
+      };
     in
     {
       # Create a derivation from the official Nextcloud apps.
@@ -30,7 +46,11 @@ let
         pkgs.fetchNextcloudApp {
           appName = pname;
           appVersion = data.version;
-          license = appBaseDefs.${pname};
+          license =
+            if licenseOverrides ? pname then
+              licenseOverrides.${pname}
+            else
+              (map (license: licenseMappings.${license}.shortName) data.licenses);
           teams = [ lib.teams.nextcloud ];
           inherit (data)
             url
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-app-license-overrides.json b/pkgs/servers/nextcloud/packages/nextcloud-app-license-overrides.json
new file mode 100644
index 000000000000..980f151a7a09
--- /dev/null
+++ b/pkgs/servers/nextcloud/packages/nextcloud-app-license-overrides.json
@@ -0,0 +1,52 @@
+{
+  "app_api" : "agpl3Plus"
+, "bookmarks": "agpl3Plus"
+, "calendar": "agpl3Plus"
+, "collectives": "agpl3Plus"
+, "contacts": "agpl3Plus"
+, "cookbook": "agpl3Plus"
+, "cospend": "agpl3Plus"
+, "deck": "agpl3Plus"
+, "end_to_end_encryption": "agpl3Plus"
+, "files_automatedtagging" : "agpl3Plus"
+, "files_markdown": "agpl3Plus"
+, "files_mindmap": "agpl3Plus"
+, "files_retention": "agpl3Plus"
+, "files_texteditor": "agpl3Plus"
+, "forms": "agpl3Plus"
+, "gpoddersync": "agpl3Only"
+, "groupfolders": "agpl3Plus"
+, "impersonate": "agpl3Plus"
+, "integration_openai": "agpl3Only"
+, "integration_deepl": "agpl3Plus"
+, "integration_paperless": "agpl3Plus"
+, "mail": "agpl3Plus"
+, "maps": "agpl3Plus"
+, "memories": "agpl3Plus"
+, "music": "agpl3Plus"
+, "news": "agpl3Plus"
+, "nextpod": "agpl3Only"
+, "notes": "agpl3Plus"
+, "oidc_login": "agpl3Only"
+, "onlyoffice": "asl20"
+, "phonetrack": "agpl3Plus"
+, "polls": "agpl3Plus"
+, "previewgenerator": "agpl3Plus"
+, "quota_warning": "agpl3Plus"
+, "qownnotesapi": "agpl3Plus"
+, "registration": "agpl3Plus"
+, "richdocuments": "agpl3Only"
+, "sociallogin": "agpl3Only"
+, "spreed": "agpl3Plus"
+, "tasks": "agpl3Plus"
+, "twofactor_admin": "agpl3Plus"
+, "twofactor_nextcloud_notification": "agpl3Only"
+, "twofactor_totp": "agpl3Plus"
+, "twofactor_webauthn": "agpl3Plus"
+, "unroundedcorners": "agpl3Only"
+, "unsplash": "agpl3Only"
+, "uppush": "agpl3Plus"
+, "user_oidc": "agpl3Plus"
+, "user_saml": "agpl3Plus"
+, "whiteboard": "agpl3Plus"
+}
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
deleted file mode 100644
index 980f151a7a09..000000000000
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  "app_api" : "agpl3Plus"
-, "bookmarks": "agpl3Plus"
-, "calendar": "agpl3Plus"
-, "collectives": "agpl3Plus"
-, "contacts": "agpl3Plus"
-, "cookbook": "agpl3Plus"
-, "cospend": "agpl3Plus"
-, "deck": "agpl3Plus"
-, "end_to_end_encryption": "agpl3Plus"
-, "files_automatedtagging" : "agpl3Plus"
-, "files_markdown": "agpl3Plus"
-, "files_mindmap": "agpl3Plus"
-, "files_retention": "agpl3Plus"
-, "files_texteditor": "agpl3Plus"
-, "forms": "agpl3Plus"
-, "gpoddersync": "agpl3Only"
-, "groupfolders": "agpl3Plus"
-, "impersonate": "agpl3Plus"
-, "integration_openai": "agpl3Only"
-, "integration_deepl": "agpl3Plus"
-, "integration_paperless": "agpl3Plus"
-, "mail": "agpl3Plus"
-, "maps": "agpl3Plus"
-, "memories": "agpl3Plus"
-, "music": "agpl3Plus"
-, "news": "agpl3Plus"
-, "nextpod": "agpl3Only"
-, "notes": "agpl3Plus"
-, "oidc_login": "agpl3Only"
-, "onlyoffice": "asl20"
-, "phonetrack": "agpl3Plus"
-, "polls": "agpl3Plus"
-, "previewgenerator": "agpl3Plus"
-, "quota_warning": "agpl3Plus"
-, "qownnotesapi": "agpl3Plus"
-, "registration": "agpl3Plus"
-, "richdocuments": "agpl3Only"
-, "sociallogin": "agpl3Only"
-, "spreed": "agpl3Plus"
-, "tasks": "agpl3Plus"
-, "twofactor_admin": "agpl3Plus"
-, "twofactor_nextcloud_notification": "agpl3Only"
-, "twofactor_totp": "agpl3Plus"
-, "twofactor_webauthn": "agpl3Plus"
-, "unroundedcorners": "agpl3Only"
-, "unsplash": "agpl3Only"
-, "uppush": "agpl3Plus"
-, "user_oidc": "agpl3Plus"
-, "user_saml": "agpl3Plus"
-, "whiteboard": "agpl3Plus"
-}
