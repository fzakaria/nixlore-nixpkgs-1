From: "Elia Argentieri" <elia@elinvention.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botamusique: 7.2.2 -> 7.2.3
Date: Tue, 02 Jan 2024 21:29:26 +0000
Message-ID: <278354.patch.a7e2cb0dd1fe@nixpkgs.nixlore.dev>
In-Reply-To: <278354@nixpkgs.nixlore.dev>
References: <278354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278354/commits/a7e2cb0dd1fe8492f5dfb7f1dcb7c0abd78e0e64
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/botamusique.nix                   |  1 -
 .../botamusique/catch-invalid-versions.patch  | 24 -------------------
 pkgs/tools/audio/botamusique/default.nix      |  5 ----
 pkgs/tools/audio/botamusique/src.json         | 12 +++++-----
 4 files changed, 6 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/tools/audio/botamusique/catch-invalid-versions.patch

diff --git a/nixos/tests/botamusique.nix b/nixos/tests/botamusique.nix
index ecb79cb69867..4ab3858d9ea5 100644
--- a/nixos/tests/botamusique.nix
+++ b/nixos/tests/botamusique.nix
@@ -22,7 +22,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
             channel = "NixOS tests";
           };
           bot = {
-            version = false;
             auto_check_update = false;
           };
         };
diff --git a/pkgs/tools/audio/botamusique/catch-invalid-versions.patch b/pkgs/tools/audio/botamusique/catch-invalid-versions.patch
deleted file mode 100644
index 39b9aae8514c..000000000000
--- a/pkgs/tools/audio/botamusique/catch-invalid-versions.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/mumbleBot.py b/mumbleBot.py
-index 11bc480..7395f41 100644
---- a/mumbleBot.py
-+++ b/mumbleBot.py
-@@ -188,11 +188,14 @@ class MumbleBot:
-             th.start()
- 
-         last_startup_version = var.db.get("bot", "version", fallback=None)
--        if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
--            var.db.set("bot", "version", self.version)
--            if var.config.getboolean("bot", "auto_check_update"):
--                changelog = util.fetch_changelog()
--                self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
-+        try:
-+            if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
-+                var.db.set("bot", "version", self.version)
-+                if var.config.getboolean("bot", "auto_check_update"):
-+                    changelog = util.fetch_changelog()
-+                    self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
-+        except version.InvalidVersion:
-+            pass
- 
-     # Set the CTRL+C shortcut
-     def ctrl_caught(self, signal, frame):
diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
index 5ad13da03894..4cd2ee307807 100644
--- a/pkgs/tools/audio/botamusique/default.nix
+++ b/pkgs/tools/audio/botamusique/default.nix
@@ -53,11 +53,6 @@ stdenv.mkDerivation rec {
     # We can't update the package at runtime with NixOS, so this patch makes
     # the !update command mention that
     ./no-runtime-update.patch
-
-    # Fix passing of invalid "git" version into version.parse, which results
-    # in an InvalidVersion exception. The upstream fix is insufficient, so
-    # we carry the correct patch downstream for now.
-    ./catch-invalid-versions.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/audio/botamusique/src.json b/pkgs/tools/audio/botamusique/src.json
index 034129ab9956..76c7e24ad967 100644
--- a/pkgs/tools/audio/botamusique/src.json
+++ b/pkgs/tools/audio/botamusique/src.json
@@ -1,13 +1,13 @@
 {
   "url": "https://github.com/azlux/botamusique",
-  "rev": "9b9b4e40ce7b077ebfa3b9be08d32025d1e43bc3",
-  "date": "2021-10-27T02:29:59+02:00",
-  "path": "/nix/store/9gxn2bw0757yrmx0xhhwq642lixyy88x-botamusique",
-  "sha256": "07n6nyi84ddqp2x8xrds7q83yfqapl5qhkcprzjsmvxhv4a3ar8q",
+  "rev": "6115a0d3ee9786b5dffb1d3a7daa461ede283bca",
+  "date": "2023-06-07T11:10:59+02:00",
+  "path": "/nix/store/7kznhhzcvfs7klgmdixqbl2a3rjfwpr5-botamusique",
+  "sha256": "M4qDlQikzfLBq3qBxAcd4ST7u77blL+09QfpPE7BIe8=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
   "leaveDotGit": false,
-  "version": "7.2.2",
-  "npmDepsHash": "sha256-IzEO7TFqIZUkhNGf0pnHbK/WFexF27RPD9lkYvmFmDw="
+  "version": "7.2.3",
+  "npmDepsHash": "sha256-Pq+2L28Zj5/5RzbgQ0AyzlnZIuRZz2/XBYuSU+LGh3I="
 }
