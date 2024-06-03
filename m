From: "berber" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloudPackages: changed README.md
Date: Mon, 03 Jun 2024 13:39:00 +0000
Message-ID: <316913.patch.3c37d739630d@nixpkgs.nixlore.dev>
In-Reply-To: <316913@nixpkgs.nixlore.dev>
References: <316913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316913/commits/3c37d739630d079897af29bf759ab0962944d9d1
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/README.md | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 469b80ef694d..5d5a24d7a411 100644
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
@@ -11,15 +23,17 @@ https://apps.nextcloud.com. The id corresponds to the last part in the app url,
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
 
 The apps will be available in the namespace `nextcloud25Packages.apps`.
 Using it together with the Nextcloud module could look like this:
