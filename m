From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] appium: do not prefix extensions with ^
Date: Tue, 04 Mar 2025 12:49:33 +0000
Message-ID: <387005.patch.a225a43260f3@nixpkgs.nixlore.dev>
In-Reply-To: <387005@nixpkgs.nixlore.dev>
References: <387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387005/commits/a225a43260f3b791d1b70fb65de9ba0a42abc9a1
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appium/build-extensions-yaml.mjs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appium/build-extensions-yaml.mjs b/pkgs/by-name/ap/appium/build-extensions-yaml.mjs
index f489da9e17e5..02fcec122555 100755
--- a/pkgs/by-name/ap/appium/build-extensions-yaml.mjs
+++ b/pkgs/by-name/ap/appium/build-extensions-yaml.mjs
@@ -33,7 +33,7 @@ for (const extension of extensions) {
             installType: "local",
             installSpec: driverName,
             installPath: extension.path,
-            appiumVersion: `^${extension.manifest.peerDependencies.appium}`,
+            appiumVersion: `${extension.manifest.peerDependencies.appium}`,
             ...extension.manifest.appium,
             driverName: undefined,
         }
@@ -46,7 +46,7 @@ for (const extension of extensions) {
             installType: "local",
             installSpec: pluginName,
             installPath: extension.path,
-            appiumVersion: `^${extension.manifest.peerDependencies.appium}`,
+            appiumVersion: `${extension.manifest.peerDependencies.appium}`,
             ...extension.manifest.appium,
         }
     }
