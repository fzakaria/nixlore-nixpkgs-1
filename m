From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium-next-server: 0.90.12 -> 0.91.5
Date: Sat, 01 Feb 2025 08:58:16 +0000
Message-ID: <378477.patch.649f78a78e25@nixpkgs.nixlore.dev>
In-Reply-To: <378477@nixpkgs.nixlore.dev>
References: <378477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378477/commits/649f78a78e2552ebce266d33237a08615b904f87
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tr/trilium-next-desktop/update.sh |  6 +-
 ...sole-logger-instead-of-rolling-files.patch | 81 ++++---------------
 .../tr/trilium-next-server/package.nix        | 25 +++++-
 3 files changed, 41 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-next-desktop/update.sh b/pkgs/by-name/tr/trilium-next-desktop/update.sh
index 763e62c467c2..2aa423d37f9f 100755
--- a/pkgs/by-name/tr/trilium-next-desktop/update.sh
+++ b/pkgs/by-name/tr/trilium-next-desktop/update.sh
@@ -18,6 +18,8 @@ setKV ./package.nix linuxSource.sha256 $sha256_linux64
 setKV ./package.nix darwinSource.sha256 $sha256_darwin64
 
 # Update server
-sha256_linux64_server=$(nix-prefetch-url --quiet https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-v${version}-server-linux-x64.tar.xz)
+sha256_linux64_server=$(nix-prefetch-url --quiet https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-linux-x64-v${version}.tar.xz)
+sha256_linux64_server_arm=$(nix-prefetch-url --quiet https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-linux-arm64-v${version}.tar.xz)
 setKV ../trilium-next-server/package.nix version $version
-setKV ../trilium-next-server/package.nix serverSource.sha256 $sha256_linux64_server
+setKV ../trilium-next-server/package.nix serverSource_x64.sha256 $sha256_linux64_server
+setKV ../trilium-next-server/package.nix serverSource_arm64.sha256 $sha256_linux64_server_arm
diff --git a/pkgs/by-name/tr/trilium-next-server/0001-Use-console-logger-instead-of-rolling-files.patch b/pkgs/by-name/tr/trilium-next-server/0001-Use-console-logger-instead-of-rolling-files.patch
index 871076a76331..e6f33b51bf24 100644
--- a/pkgs/by-name/tr/trilium-next-server/0001-Use-console-logger-instead-of-rolling-files.patch
+++ b/pkgs/by-name/tr/trilium-next-server/0001-Use-console-logger-instead-of-rolling-files.patch
@@ -2,78 +2,29 @@ diff --git a/src/services/log.js b/src/services/log.js
 index 2840c185a..7fb16dd08 100644
 --- a/src/services/log.js
 +++ b/src/services/log.js
-@@ -1,45 +1,12 @@
- "use strict";
--import fs from "fs";
--import dataDir from "./data_dir.js";
+@@ -3,9 +3,6 @@ import fs from "fs";
+ import dataDir from "./data_dir.js";
  import cls from "./cls.js";
+ import { isWindows } from "./utils.js";
 -if (!fs.existsSync(dataDir.LOG_DIR)) {
 -    fs.mkdirSync(dataDir.LOG_DIR, 0o700);
 -}
--let logFile;
+ let logFile;
  const SECOND = 1000;
  const MINUTE = 60 * SECOND;
--const HOUR = 60 * MINUTE;
--const DAY = 24 * HOUR;
--const NEW_LINE = process.platform === "win32" ? '\r\n' : '\n';
--let todaysMidnight;
--initLogFile();
--function getTodaysMidnight() {
--    const now = new Date();
--    return new Date(now.getFullYear(), now.getMonth(), now.getDate());
--}
--function initLogFile() {
--    todaysMidnight = getTodaysMidnight();
--    const path = `${dataDir.LOG_DIR}/trilium-${formatDate()}.log`;
--    if (logFile) {
--        logFile.end();
--    }
--    logFile = fs.createWriteStream(path, { flags: 'a' });
--}
--function checkDate(millisSinceMidnight) {
--    if (millisSinceMidnight >= DAY) {
--        initLogFile();
--        millisSinceMidnight -= DAY;
--    }
--    return millisSinceMidnight;
--}
- function log(str) {
-     const bundleNoteId = cls.get("bundleNoteId");
-     if (bundleNoteId) {
-         str = `[Script ${bundleNoteId}] ${str}`;
--    }
--    let millisSinceMidnight = Date.now() - todaysMidnight.getTime();
--    millisSinceMidnight = checkDate(millisSinceMidnight);
+@@ -24,7 +21,6 @@ function initLogFile() {
+     if (logFile) {
+         logFile.end();
+     }
+-    logFile = fs.createWriteStream(path, { flags: "a" });
+ }
+ function checkDate(millisSinceMidnight) {
+     if (millisSinceMidnight >= DAY) {
+@@ -40,7 +36,6 @@ function log(str) {
+     }
+     let millisSinceMidnight = Date.now() - todaysMidnight.getTime();
+     millisSinceMidnight = checkDate(millisSinceMidnight);
 -    logFile.write(`${formatTime(millisSinceMidnight)} ${str}${NEW_LINE}`);
-+    }    
      console.log(str);
  }
  function info(message) {
-@@ -61,27 +28,6 @@ function request(req, res, timeMs, responseLength = "?") {
-     info((timeMs >= 10 ? "Slow " : "") +
-         `${res.statusCode} ${req.method} ${req.url} with ${responseLength} bytes took ${timeMs}ms`);
- }
--function pad(num) {
--    num = Math.floor(num);
--    return num < 10 ? (`0${num}`) : num.toString();
--}
--function padMilli(num) {
--    if (num < 10) {
--        return `00${num}`;
--    }
--    else if (num < 100) {
--        return `0${num}`;
--    }
--    else {
--        return num.toString();
--    }
--}
--function formatTime(millisSinceMidnight) {
--    return `${pad(millisSinceMidnight / HOUR)}:${pad((millisSinceMidnight % HOUR) / MINUTE)}:${pad((millisSinceMidnight % MINUTE) / SECOND)}.${padMilli(millisSinceMidnight % SECOND)}`;
--}
--function formatDate() {
--    return `${pad(todaysMidnight.getFullYear())}-${pad(todaysMidnight.getMonth() + 1)}-${pad(todaysMidnight.getDate())}`;
--}
- export default {
-     info,
-     error,
diff --git a/pkgs/by-name/tr/trilium-next-server/package.nix b/pkgs/by-name/tr/trilium-next-server/package.nix
index 4c29d71ebd4d..3d0287479ec8 100644
--- a/pkgs/by-name/tr/trilium-next-server/package.nix
+++ b/pkgs/by-name/tr/trilium-next-server/package.nix
@@ -7,10 +7,20 @@
 }:
 
 let
-  version = "0.90.12";
+  version = "0.91.5";
 
-  serverSource.url = "https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-v${version}-server-linux-x64.tar.xz";
-  serverSource.sha256 = "0gvb01cj334n805rs230xwwcv4rf2z2giikpagw8wqrs54gy3b35";
+  serverSource_x64.url = "https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-linux-x64-v${version}.tar.xz";
+  serverSource_x64.sha256 = "sha256-zLq3Dfgdz01Ds3eNqd5MrgQ5Jy7Ioj3UwnaR+Mt1IjE=";
+  serverSource_arm64.url = "https://github.com/TriliumNext/Notes/releases/download/v${version}/TriliumNextNotes-linux-arm64-v${version}.tar.xz";
+  serverSource_arm64.sha256 = "0bih1v3lfmrjdvsdrlfayq23b3dnb2gpszxlvchgx4vq98nqdc8f";
+
+  serverSource =
+    if stdenv.hostPlatform.isx86_64 then
+      serverSource_x64
+    else if stdenv.hostPlatform.isAarch64 then
+      serverSource_arm64
+    else
+      throw "${stdenv.hostPlatform.config} not supported by trilium-next-server";
 in
 stdenv.mkDerivation {
   pname = "trilium-next-server";
@@ -45,6 +55,10 @@ stdenv.mkDerivation {
       --chdir "$out/share/trilium-server" \
       --add-flags "src/main"
 
+    # Clean up broken symlinks and build tools.
+    rm "$out"/share/trilium-server/node/bin/{npm,npx}
+    rm -r "$out"/share/trilium-server/node_modules/{@npmcli,@rollup,@babel}
+
     runHook postInstall
   '';
 
@@ -53,7 +67,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/TriliumNext/Notes";
     license = lib.licenses.agpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     maintainers = with lib.maintainers; [
       eliandoran
       fliegendewurst
