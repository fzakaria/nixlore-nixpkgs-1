From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subfinder: Disable version check on startup
Date: Mon, 16 Dec 2024 22:02:16 +0000
Message-ID: <365710.patch.459a729de6b2@nixpkgs.nixlore.dev>
In-Reply-To: <365710@nixpkgs.nixlore.dev>
References: <365710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365710/commits/459a729de6b2ca4f248477e8cebfa5052196f548
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subfinder/disable-update-check.patch | 11 +++++++++++
 pkgs/by-name/su/subfinder/package.nix                |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/su/subfinder/disable-update-check.patch

diff --git a/pkgs/by-name/su/subfinder/disable-update-check.patch b/pkgs/by-name/su/subfinder/disable-update-check.patch
new file mode 100644
index 000000000000..18b16babea23
--- /dev/null
+++ b/pkgs/by-name/su/subfinder/disable-update-check.patch
@@ -0,0 +1,11 @@
+--- a/v2/pkg/runner/options.go
++++ b/v2/pkg/runner/options.go
+@@ -107,7 +107,7 @@ func ParseOptions() *Options {
+ 
+ 	flagSet.CreateGroup("update", "Update",
+ 		flagSet.CallbackVarP(GetUpdateCallback(), "update", "up", "update subfinder to latest version"),
+-		flagSet.BoolVarP(&options.DisableUpdateCheck, "disable-update-check", "duc", false, "disable automatic subfinder update check"),
++		flagSet.BoolVarP(&options.DisableUpdateCheck, "disable-update-check", "duc", true, "disable automatic subfinder update check"),
+ 	)
+ 
+ 	flagSet.CreateGroup("output", "Output",
diff --git a/pkgs/by-name/su/subfinder/package.nix b/pkgs/by-name/su/subfinder/package.nix
index 8a24177d1bad..a8f16da75518 100644
--- a/pkgs/by-name/su/subfinder/package.nix
+++ b/pkgs/by-name/su/subfinder/package.nix
@@ -19,6 +19,11 @@ buildGoModule rec {
 
   modRoot = "./v2";
 
+  patches = [
+    # Disable automatic version check
+    ./disable-update-check.patch
+  ];
+
   subPackages = [
     "cmd/subfinder/"
   ];
