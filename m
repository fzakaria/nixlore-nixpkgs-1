From: "berber" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloudPackages: edit README.md
Date: Wed, 19 Mar 2025 16:14:05 +0000
Message-ID: <391306.patch.c86a9eabb9a2@nixpkgs.nixlore.dev>
In-Reply-To: <391306@nixpkgs.nixlore.dev>
References: <391306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391306/commits/c86a9eabb9a27ec432cb7f4772b7950b088353ee
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/README.md | 30 +++++++++++++++++------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 0b325848f2ed..93d1436b25b2 100644
--- a/pkgs/servers/nextcloud/packages/README.md
+++ b/pkgs/servers/nextcloud/packages/README.md
@@ -1,4 +1,16 @@
-= Adding apps =
+## Updating apps
+
+To regenerate the nixpkgs nextcloudPackages set, run:
+
+```
+./generate.sh
+```
+
+After that you can commit and submit the changes in a pull request.
+
+## Adding apps
+
+**Before adding an app and making a pull request to nixpkgs, please first update as described above in a separate commit.**
 
 To extend the nextcloudPackages set, add a new line to the corresponding json
 file with the id of the app:
@@ -11,27 +23,29 @@ https://apps.nextcloud.com. The id corresponds to the last part in the app url,
 for example `breezedark` for the app with the url
 `https://apps.nextcloud.com/apps/breezedark`.
 
-To regenerate the nixpkgs nextcloudPackages set, run:
+Then regenerate the nixpkgs nextcloudPackages set by running:
 
 ```
 ./generate.sh
 ```
 
-After that you can commit and submit the changes.
+**Make sure that in this update, only the app added to `nextcloud-apps.json` gets updated.**
+
+After that you can commit and submit the changes in a pull request.
 
-= Usage with the Nextcloud module =
+## Usage with the Nextcloud module
 
-The apps will be available in the namespace `nextcloud25Packages.apps`.
+The apps will be available in the namespace `nextcloud31Packages.apps` (and for older versions of Nextcloud similarly).
 Using it together with the Nextcloud module could look like this:
 
-```nix
+```
 {
   services.nextcloud = {
     enable = true;
-    package = pkgs.nextcloud25;
+    package = pkgs.nextcloud31;
     hostName = "localhost";
     config.adminpassFile = "${pkgs.writeText "adminpass" "hunter2"}";
-    extraApps = with pkgs.nextcloud25Packages.apps; {
+    extraApps = with pkgs.nextcloud31Packages.apps; {
       inherit mail calendar contact;
     };
     extraAppsEnable = true;
