From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloudApps: allow specific multiple licenses
Date: Sun, 18 Aug 2024 12:32:10 +0000
Message-ID: <335595.patch.0fb5011ba1bb@nixpkgs.nixlore.dev>
In-Reply-To: <335595@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595/commits/0fb5011ba1bb7ee7b0023c17ef87bd656e46e150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchnextcloudapp/default.nix             |  4 +-
 pkgs/servers/nextcloud/packages/default.nix   |  3 +-
 .../nextcloud/packages/nextcloud-apps.json    | 76 +++++++++----------
 3 files changed, 41 insertions(+), 42 deletions(-)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index 2f5b7504c091..4f80848bad12 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -4,7 +4,7 @@
 , sha256 ? ""
 , appName ? null
 , appVersion ? null
-, license
+, licenses
 , patches ? [ ]
 , description ? null
 , homepage ? null
@@ -15,7 +15,7 @@ applyPatches ({
   src = (if unpack then fetchzip else fetchurl) {
     inherit url hash sha256;
     meta = {
-      license = lib.licenses.${license};
+      license = map (license: lib.licenses.${license}) licenses;
       longDescription = description;
       inherit homepage;
     } // lib.optionalAttrs (description != null) {
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 7158bf8a2d0a..a70314441cf2 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -7,7 +7,6 @@
   pkgs,
   newScope,
   apps,
-  callPackage,
 }:
 
 let
@@ -29,7 +28,7 @@ let
         pkgs.fetchNextcloudApp {
           appName = pname;
           appVersion = data.version;
-          license = appBaseDefs.${pname};
+          licenses = appBaseDefs.${pname};
           inherit (data)
             url
             hash
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 3118d4418cfd..c8931a48e709 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -1,40 +1,40 @@
 {
-  "bookmarks": "agpl3Plus"
-, "calendar": "agpl3Plus"
-, "contacts": "agpl3Plus"
-, "cookbook": "agpl3Plus"
-, "cospend": "agpl3Plus"
-, "deck": "agpl3Plus"
-, "end_to_end_encryption": "agpl3Plus"
-, "files_texteditor": "agpl3Plus"
-, "files_markdown": "agpl3Plus"
-, "forms": "agpl3Plus"
-, "gpoddersync": "agpl3Only"
-, "groupfolders": "agpl3Plus"
-, "impersonate": "agpl3Plus"
-, "integration_openai": "agpl3Only"
-, "integration_paperless": "agpl3Plus"
-, "mail": "agpl3Plus"
-, "maps": "agpl3Plus"
-, "memories": "agpl3Plus"
-, "music": "agpl3Plus"
-, "news": "agpl3Plus"
-, "notes": "agpl3Plus"
-, "notify_push": "agpl3Plus"
-, "onlyoffice": "asl20"
-, "phonetrack": "agpl3Plus"
-, "polls": "agpl3Plus"
-, "previewgenerator": "agpl3Plus"
-, "qownnotesapi": "agpl3Plus"
-, "registration": "agpl3Plus"
-, "richdocuments": "agpl3Only"
-, "spreed": "agpl3Plus"
-, "tasks": "agpl3Plus"
-, "twofactor_nextcloud_notification": "agpl3Only"
-, "twofactor_totp": "agpl3Plus"
-, "twofactor_webauthn": "agpl3Plus"
-, "unroundedcorners": "agpl3Only"
-, "unsplash": "agpl3Only"
-, "user_oidc": "agpl3Plus"
-, "user_saml": "agpl3Plus"
+  "bookmarks": [ "agpl3Plus" ]
+, "calendar": [ "agpl3Plus" ]
+, "contacts": [ "agpl3Plus" ]
+, "cookbook": [ "agpl3Plus" ]
+, "cospend": [ "agpl3Plus" ]
+, "deck": [ "agpl3Plus" ]
+, "end_to_end_encryption": [ "agpl3Plus" ]
+, "files_texteditor": [ "agpl3Plus" ]
+, "files_markdown": [ "agpl3Plus" ]
+, "forms": [ "agpl3Plus" ]
+, "gpoddersync": [ "agpl3Only" ]
+, "groupfolders": [ "agpl3Plus" ]
+, "impersonate": [ "agpl3Plus" ]
+, "integration_openai": [ "agpl3Only" ]
+, "integration_paperless": [ "agpl3Plus" ]
+, "mail": [ "agpl3Plus" ]
+, "maps": [ "agpl3Plus" ]
+, "memories": [ "agpl3Plus" ]
+, "music": [ "agpl3Plus" ]
+, "news": [ "agpl3Plus" ]
+, "notes": [ "agpl3Plus" ]
+, "notify_push": [ "agpl3Plus" ]
+, "onlyoffice": [ "asl20" ]
+, "phonetrack": [ "agpl3Plus" ]
+, "polls": [ "agpl3Plus" ]
+, "previewgenerator": [ "agpl3Plus" ]
+, "qownnotesapi": [ "agpl3Plus" ]
+, "registration": [ "agpl3Plus" ]
+, "richdocuments": [ "agpl3Only" ]
+, "spreed": [ "agpl3Plus" ]
+, "tasks": [ "agpl3Plus" ]
+, "twofactor_nextcloud_notification": [ "agpl3Only" ]
+, "twofactor_totp": [ "agpl3Plus" ]
+, "twofactor_webauthn": [ "agpl3Plus" ]
+, "unroundedcorners": [ "agpl3Only" ]
+, "unsplash": [ "agpl3Only" ]
+, "user_oidc": [ "agpl3Plus" ]
+, "user_saml": [ "agpl3Plus" ]
 }
