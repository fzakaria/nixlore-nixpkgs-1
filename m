From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backrest: 1.14.1 -> 1.15.1
Date: Sat, 12 Dec 2026 15:19:08 +0000
Message-ID: <601399.patch.f844ebc162b8@nixpkgs.nixlore.dev>
In-Reply-To: <601399@nixpkgs.nixlore.dev>
References: <601399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601399/commits/f844ebc162b86b7ab762cdd091035380db112f19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit d384dbb97ca77da9b5c0e0a93376d5d09f5d829c)
---
 ...d-import-github.com-ncruces-go-sqlit.patch | 52 -------------------
 ...0002-fix-exit-after-printing-version.patch | 26 ----------
 ...3-fix-quit-tray-on-graceful-shutdown.patch | 28 ----------
 pkgs/by-name/ba/backrest/inlang-plugins.json  |  8 +--
 pkgs/by-name/ba/backrest/package.nix          | 17 ++----
 5 files changed, 8 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/ba/backrest/0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
 delete mode 100644 pkgs/by-name/ba/backrest/0002-fix-exit-after-printing-version.patch
 delete mode 100644 pkgs/by-name/ba/backrest/0003-fix-quit-tray-on-graceful-shutdown.patch

diff --git a/pkgs/by-name/ba/backrest/0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch b/pkgs/by-name/ba/backrest/0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
deleted file mode 100644
index 2212a241e92d..000000000000
--- a/pkgs/by-name/ba/backrest/0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From c2d19683ba90d7cd3919ca3ea21ae4332d3ea82b Mon Sep 17 00:00:00 2001
-From: phanirithvij <phanirithvij2000@gmail.com>
-Date: Sun, 12 Jul 2026 14:39:09 +0530
-Subject: [PATCH 1/3] fix: rm deprecated import
- github.com/ncruces/go-sqlite3/embed
-
-Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
----
- internal/kvstore/sqlitekvstore.go         | 1 -
- internal/logstore/logstore.go             | 1 -
- internal/oplog/sqlitestore/sqlitestore.go | 1 -
- 3 files changed, 3 deletions(-)
-
-diff --git a/internal/kvstore/sqlitekvstore.go b/internal/kvstore/sqlitekvstore.go
-index 9453228..e360a2c 100644
---- a/internal/kvstore/sqlitekvstore.go
-+++ b/internal/kvstore/sqlitekvstore.go
-@@ -8,7 +8,6 @@ import (
- 	"strings"
- 
- 	_ "github.com/ncruces/go-sqlite3/driver"
--	_ "github.com/ncruces/go-sqlite3/embed"
- )
- 
- var ErrNotExist = errors.New("key does not exist")
-diff --git a/internal/logstore/logstore.go b/internal/logstore/logstore.go
-index 48e0509..dd6ac17 100644
---- a/internal/logstore/logstore.go
-+++ b/internal/logstore/logstore.go
-@@ -17,7 +17,6 @@ import (
- 
- 	"github.com/hashicorp/go-multierror"
- 	_ "github.com/ncruces/go-sqlite3/driver"
--	_ "github.com/ncruces/go-sqlite3/embed"
- 	"go.uber.org/zap"
- )
- 
-diff --git a/internal/oplog/sqlitestore/sqlitestore.go b/internal/oplog/sqlitestore/sqlitestore.go
-index 41b12ac..08a53e0 100644
---- a/internal/oplog/sqlitestore/sqlitestore.go
-+++ b/internal/oplog/sqlitestore/sqlitestore.go
-@@ -27,7 +27,6 @@ import (
- 
- 	"github.com/gofrs/flock"
- 	_ "github.com/ncruces/go-sqlite3/driver"
--	_ "github.com/ncruces/go-sqlite3/embed"
- 	"github.com/ncruces/go-sqlite3/vfs"
- 	"github.com/ncruces/go-sqlite3/vfs/memdb"
- 	_ "github.com/ncruces/go-sqlite3/vfs/memdb"
--- 
-2.54.0
-
diff --git a/pkgs/by-name/ba/backrest/0002-fix-exit-after-printing-version.patch b/pkgs/by-name/ba/backrest/0002-fix-exit-after-printing-version.patch
deleted file mode 100644
index d78462d64dde..000000000000
--- a/pkgs/by-name/ba/backrest/0002-fix-exit-after-printing-version.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 2d84683ee874d9f7ca506c61f810aaf4bdc06e63 Mon Sep 17 00:00:00 2001
-From: phanirithvij <phanirithvij2000@gmail.com>
-Date: Sun, 12 Jul 2026 15:12:39 +0530
-Subject: [PATCH 2/3] fix: exit after printing version
-
-Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
----
- cmd/backrest/backrest.go | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cmd/backrest/backrest.go b/cmd/backrest/backrest.go
-index dd59512..9c0ca7e 100644
---- a/cmd/backrest/backrest.go
-+++ b/cmd/backrest/backrest.go
-@@ -58,7 +58,7 @@ func runApp() {
- 	flag.Parse()
- 	if *printVersion {
- 		fmt.Printf("backrest version: %s, commit: %s\n", version, commit)
--		return
-+		os.Exit(0)
- 	}
- 	installLoggers(version, commit)
- 
--- 
-2.54.0
-
diff --git a/pkgs/by-name/ba/backrest/0003-fix-quit-tray-on-graceful-shutdown.patch b/pkgs/by-name/ba/backrest/0003-fix-quit-tray-on-graceful-shutdown.patch
deleted file mode 100644
index 6137bd5136b0..000000000000
--- a/pkgs/by-name/ba/backrest/0003-fix-quit-tray-on-graceful-shutdown.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 809a1e95a2d322ac2c00f95a274b639860d3b5bc Mon Sep 17 00:00:00 2001
-From: phanirithvij <phanirithvij2000@gmail.com>
-Date: Sun, 12 Jul 2026 16:07:29 +0530
-Subject: [PATCH 3/3] fix: quit tray on graceful shutdown
-
----
- cmd/backrest/tray.go | 5 ++++-
- 1 file changed, 4 insertions(+), 1 deletion(-)
-
-diff --git a/cmd/backrest/tray.go b/cmd/backrest/tray.go
-index 68db4f2..cca1b36 100644
---- a/cmd/backrest/tray.go
-+++ b/cmd/backrest/tray.go
-@@ -16,7 +16,10 @@ func startTray() {
- 	status := newTrayStatus()
- 	// Observe oplog status in-process so the icon can reflect backup state.
- 	onOpLogReady = status.attach
--	go runApp()
-+	go func() {
-+		runApp()
-+		systray.Quit()
-+	}()
- 	systray.Run(func() { onReady(status) }, func() {})
- }
- 
--- 
-2.54.0
-
diff --git a/pkgs/by-name/ba/backrest/inlang-plugins.json b/pkgs/by-name/ba/backrest/inlang-plugins.json
index dca8065f7b93..c53cf24fd1dc 100644
--- a/pkgs/by-name/ba/backrest/inlang-plugins.json
+++ b/pkgs/by-name/ba/backrest/inlang-plugins.json
@@ -1,10 +1,10 @@
 {
   "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4/dist/index.js": {
-    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.4.0/dist/index.js",
-    "hash": "sha256-lIZViAHAjrsBgiPFHCBEtsPCP8KowOeJSleIKzT+tso="
+    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.6.4/dist/index.js",
+    "hash": "sha256-4HWYlGjFzgggrAAwBEpkWjyXmYc0ixZXuK9tcWtq1wQ="
   },
   "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2/dist/index.js": {
-    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.2.9/dist/index.js",
-    "hash": "sha256-hYYvYwV5O1a/2a/lNosJbmP7Kuqzi3eZwFFRe+NJnAs="
+    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.4.6/dist/index.js",
+    "hash": "sha256-DBW+f48mfmRbyC0vgc0Dce+r0pCMtaBBQNpjRfBqLWU="
   }
 }
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 3769f03ead7a..1a602270f8d0 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -22,13 +22,13 @@ let
   pnpm = pnpm_11;
 
   pname = "backrest";
-  version = "1.14.1";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "garethgeorge";
     repo = "backrest";
     tag = "v${version}";
-    hash = "sha256-RxjPjvnKy8UM1OXRklJF/HSZ6FMiHWYQBsZ6owMJMF0=";
+    hash = "sha256-a4WfyAiTXLeFm2exOfv7kBCasqm7qGvoida+1l9L+n0=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -62,7 +62,7 @@ let
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/webui";
       fetcherVersion = 4;
-      hash = "sha256-y6NYFPepibiTuvPMwyc5cN3TwAc2W7RtPbCmzWDozNQ=";
+      hash = "sha256-ml6IRGtsXWczExOj8n/J1G44a3X0LbUpOptZkS9jtrg=";
     };
 
     postPatch = ''
@@ -98,15 +98,6 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
-  patches = [
-    # https://github.com/garethgeorge/backrest/pull/1293
-    ./0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
-    # https://github.com/garethgeorge/backrest/pull/1294
-    ./0002-fix-exit-after-printing-version.patch
-    # https://github.com/garethgeorge/backrest/pull/1295
-    ./0003-fix-quit-tray-on-graceful-shutdown.patch
-  ];
-
   postPatch = ''
     sed -i -e \
       '/func installRestic(targetPath string) error {/a\
@@ -115,7 +106,7 @@ buildGoModule (finalAttrs: {
   '';
 
   proxyVendor = true;
-  vendorHash = "sha256-yadRulgtcDPthWLeTydcMol/vwriflKvDu7zgoehZCM=";
+  vendorHash = "sha256-b87O6sTBDBvIazF25C6hC+3JAwUOlrWDntk4AYtmZp8=";
 
   subPackages = [ "cmd/backrest" ];
 
