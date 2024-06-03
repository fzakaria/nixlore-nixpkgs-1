From: "berber" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloudPackages: edit README.md
Date: Mon, 03 Jun 2024 14:17:55 +0000
Message-ID: <316928.patch.d79d52cc506a@nixpkgs.nixlore.dev>
In-Reply-To: <316928@nixpkgs.nixlore.dev>
References: <316928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316928/commits/d79d52cc506a00d444c2516b8decffad7ac5c8fe
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/README.md | 28 +++++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 0b325848f2ed..bd35c6575f76 100644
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
@@ -11,24 +23,26 @@ https://apps.nextcloud.com. The id corresponds to the last part in the app url,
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
+The apps will be available in the namespace `nextcloud28Packages.apps`.
 Using it together with the Nextcloud module could look like this:
 
-```nix
+```
 {
   services.nextcloud = {
     enable = true;
-    package = pkgs.nextcloud25;
+    package = pkgs.nextcloud28;
     hostName = "localhost";
     config.adminpassFile = "${pkgs.writeText "adminpass" "hunter2"}";
     extraApps = with pkgs.nextcloud25Packages.apps; {
