From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: fix error & hang at startup when using system vencord
Date: Sat, 19 Apr 2025 02:50:12 +0000
Message-ID: <399932.patch.4d7196049ff7@nixpkgs.nixlore.dev>
In-Reply-To: <399932@nixpkgs.nixlore.dev>
References: <399932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399932/commits/4d7196049ff7687ae7f6bf848b33d8f849311566
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After Vesktop v1.5.6, the following error is observed at startup, and the application hangs on the startup sequence:
Vesktop v1.5.6
(node:241303) UnhandledPromiseRejectionWarning: Error: EROFS: read-only file system, open '/nix/store/mrbmnrr5sik0559ccwgg6gmfbh7hn5q6-vencord-1.11.9/package.json'
    at async open (node:internal/fs/promises:639:25)
    at async writeFile (node:internal/fs/promises:1216:14)
    at async Promise.all (index 1)
    at async fo (VCDMain:13:846)
    at async Te (VCDMain:15:4976)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:241303) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)
---
 pkgs/by-name/ve/vesktop/use_system_vencord.patch | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/use_system_vencord.patch b/pkgs/by-name/ve/vesktop/use_system_vencord.patch
index 99ac643ef653..0354fdb9f3e3 100644
--- a/pkgs/by-name/ve/vesktop/use_system_vencord.patch
+++ b/pkgs/by-name/ve/vesktop/use_system_vencord.patch
@@ -1,5 +1,5 @@
 diff --git a/src/main/constants.ts b/src/main/constants.ts
-index 40d91a5..7b46bbf 100644
+index 01bdd80..e72b065 100644
 --- a/src/main/constants.ts
 +++ b/src/main/constants.ts
 @@ -49,7 +49,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
@@ -11,3 +11,17 @@ index 40d91a5..7b46bbf 100644
  
  export const USER_AGENT = `Vesktop/${app.getVersion()} (https://github.com/Vencord/Vesktop)`;
  
+diff --git a/src/main/utils/vencordLoader.ts b/src/main/utils/vencordLoader.ts
+index 85b6112..5cdf4bc 100644
+--- a/src/main/utils/vencordLoader.ts
++++ b/src/main/utils/vencordLoader.ts
+@@ -63,8 +63,7 @@ const existsAsync = (path: string) =>
+         .catch(() => false);
+ 
+ export async function isValidVencordInstall(dir: string) {
+-    const results = await Promise.all(["package.json", ...FILES_TO_DOWNLOAD].map(f => existsAsync(join(dir, f))));
+-    return !results.includes(false);
++    return true;
+ }
+ 
+ export async function ensureVencordFiles() {
