From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] webcord-vencord: move to pkgs/by-name
Date: Sat, 04 May 2024 06:21:07 +0000
Message-ID: <308993.patch.3996e53c2d1f@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993/commits/3996e53c2d1f352c184ae5b91ff2ff71f50b916d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../webcord-vencord/add-extension.patch       | 12 ----------
 .../webcord/webcord-vencord/default.nix       | 22 -------------------
 .../we/webcord-vencord/add-extension.patch    | 12 ++++++++++
 pkgs/by-name/we/webcord-vencord/package.nix   | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/add-extension.patch
 delete mode 100644 pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
 create mode 100644 pkgs/by-name/we/webcord-vencord/add-extension.patch
 create mode 100644 pkgs/by-name/we/webcord-vencord/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/add-extension.patch b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/add-extension.patch
deleted file mode 100644
index 888dad1eee11..000000000000
--- a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/add-extension.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/sources/code/common/main.ts b/sources/code/common/main.ts
-index 3936ee0..bd745ef 100644
---- a/sources/code/common/main.ts
-+++ b/sources/code/common/main.ts
-@@ -358,6 +358,7 @@ app.userAgentFallback = getUserAgent(process.versions.chrome, userAgent.mobile,
- const singleInstance = app.requestSingleInstanceLock();
- 
- function main(): void {
-+  session.defaultSession.loadExtension("@vencord@");
-   if (overwriteMain) {
-     // Execute flag-specific functions for ready application.
-     overwriteMain();
diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
deleted file mode 100644
index 3f0c743cf280..000000000000
--- a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ webcord
-, substituteAll
-, lib
-, vencord-web-extension
-}:
-
-# nixpkgs-update: no auto update
-webcord.overrideAttrs (old: {
-  pname = "webcord-vencord";
-
-  patches = (old.patches or [ ]) ++ [
-    (substituteAll {
-      src = ./add-extension.patch;
-      vencord = vencord-web-extension;
-    })
-  ];
-
-  meta = with lib; old.meta // {
-    description = "Webcord with Vencord web extension";
-    maintainers = with maintainers; [ FlafyDev NotAShelf ];
-  };
-})
diff --git a/pkgs/by-name/we/webcord-vencord/add-extension.patch b/pkgs/by-name/we/webcord-vencord/add-extension.patch
new file mode 100644
index 000000000000..888dad1eee11
--- /dev/null
+++ b/pkgs/by-name/we/webcord-vencord/add-extension.patch
@@ -0,0 +1,12 @@
+diff --git a/sources/code/common/main.ts b/sources/code/common/main.ts
+index 3936ee0..bd745ef 100644
+--- a/sources/code/common/main.ts
++++ b/sources/code/common/main.ts
+@@ -358,6 +358,7 @@ app.userAgentFallback = getUserAgent(process.versions.chrome, userAgent.mobile,
+ const singleInstance = app.requestSingleInstanceLock();
+ 
+ function main(): void {
++  session.defaultSession.loadExtension("@vencord@");
+   if (overwriteMain) {
+     // Execute flag-specific functions for ready application.
+     overwriteMain();
diff --git a/pkgs/by-name/we/webcord-vencord/package.nix b/pkgs/by-name/we/webcord-vencord/package.nix
new file mode 100644
index 000000000000..3f0c743cf280
--- /dev/null
+++ b/pkgs/by-name/we/webcord-vencord/package.nix
@@ -0,0 +1,22 @@
+{ webcord
+, substituteAll
+, lib
+, vencord-web-extension
+}:
+
+# nixpkgs-update: no auto update
+webcord.overrideAttrs (old: {
+  pname = "webcord-vencord";
+
+  patches = (old.patches or [ ]) ++ [
+    (substituteAll {
+      src = ./add-extension.patch;
+      vencord = vencord-web-extension;
+    })
+  ];
+
+  meta = with lib; old.meta // {
+    description = "Webcord with Vencord web extension";
+    maintainers = with maintainers; [ FlafyDev NotAShelf ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e19afe8bf55..4b9377590668 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35575,8 +35575,6 @@ with pkgs;
 
   webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_29; };
 
-  webcord-vencord = callPackage ../applications/networking/instant-messengers/webcord/webcord-vencord { };
-
   webex = callPackage ../applications/networking/instant-messengers/webex { };
 
   webmacs = libsForQt5.callPackage ../applications/networking/browsers/webmacs {
