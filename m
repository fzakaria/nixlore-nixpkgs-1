From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-clash: 1.9.5 -> 1.9.7
Date: Mon, 12 May 2025 23:56:09 +0000
Message-ID: <406616.patch.ddff02895496@nixpkgs.nixlore.dev>
In-Reply-To: <406616@nixpkgs.nixlore.dev>
References: <406616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406616/commits/ddff028954968161f02864a4a40847db89100ef4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-clash/bridge.patch | 38 +++++++++-------------
 pkgs/by-name/gu/gui-for-clash/package.nix  | 18 ++++------
 2 files changed, 22 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-clash/bridge.patch b/pkgs/by-name/gu/gui-for-clash/bridge.patch
index 8d6600e8519a..47ca878a594f 100644
--- a/pkgs/by-name/gu/gui-for-clash/bridge.patch
+++ b/pkgs/by-name/gu/gui-for-clash/bridge.patch
@@ -1,39 +1,31 @@
 --- a/bridge/bridge.go	2024-12-25 20:53:45.504021585 +0000
 +++ b/bridge/bridge.go	2024-12-25 21:02:20.318422528 +0000
-@@ -38,11 +38,6 @@
- 
- func InitBridge(fs embed.FS) {
- 	// step1: Set Env
+@@ -41,13 +41,13 @@
+ }
+
+ func CreateApp(fs embed.FS) *App {
 -	exePath, err := os.Executable()
 -	if err != nil {
 -		panic(err)
--	}
--
- 	for _, v := range os.Args {
- 		if v == "tasksch" {
- 			Env.FromTaskSch = true
-@@ -50,8 +45,13 @@
- 		}
- 	}
- 
--	Env.BasePath = filepath.Dir(exePath)
--	Env.AppName = filepath.Base(exePath)
 +	Env.AppName = "GUI.for.Clash"
 +	xdgDataHome := os.Getenv("XDG_DATA_HOME")
 +	if xdgDataHome == "" {
 +		homeDir, _ := os.UserHomeDir()
 +		xdgDataHome = filepath.Join(homeDir, ".local", "share")
-+	}
+ 	}
+-
+-	Env.BasePath = filepath.Dir(exePath)
+-	Env.AppName = filepath.Base(exePath)
 +	Env.BasePath = filepath.Join(xdgDataHome, Env.AppName)
- 
- 	// step2: Create a persistent data symlink
- 	if Env.OS == "darwin" {
-@@ -128,7 +128,7 @@
+
+ 	if slices.Contains(os.Args, "tasksch") {
+ 		Env.FromTaskSch = true
+@@ -76,7 +76,7 @@
  }
- 
+
  func (a *App) RestartApp() FlagResult {
 -	exePath := Env.BasePath + "/" + Env.AppName
 +	exePath := "@basepath@/bin" + "/" + Env.AppName
- 
+
  	cmd := exec.Command(exePath)
- 	HideExecWindow(cmd)
+ 	SetCmdWindowHidden(cmd)
\ No newline at end of file
diff --git a/pkgs/by-name/gu/gui-for-clash/package.nix b/pkgs/by-name/gu/gui-for-clash/package.nix
index ce4b2461b137..b2dcd36565c2 100644
--- a/pkgs/by-name/gu/gui-for-clash/package.nix
+++ b/pkgs/by-name/gu/gui-for-clash/package.nix
@@ -1,10 +1,10 @@
 {
+  lib,
   stdenv,
   nodejs,
   pnpm_9,
   fetchFromGitHub,
   buildGoModule,
-  lib,
   wails,
   webkitgtk_4_0,
   pkg-config,
@@ -17,13 +17,13 @@
 
 let
   pname = "gui-for-clash";
-  version = "1.9.5";
+  version = "1.9.7";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.Clash";
     tag = "v${version}";
-    hash = "sha256-XQbiric4iAxvWRLKCCZtDrpFpPCylQlwnCm9dHSq/KM=";
+    hash = "sha256-Ij9zyBzYpAfDEjJXqOiPxun+5e1T5j3juYudpvraBcQ=";
   };
 
   metaCommon = {
@@ -43,7 +43,7 @@ let
     pnpmDeps = pnpm_9.fetchDeps {
       inherit (finalAttrs) pname version src;
       sourceRoot = "${finalAttrs.src.name}/frontend";
-      hash = "sha256-5SVu8eCyN89k6BvNEqgs4hOrP5IjvjUZrzrVuDwtYCk=";
+      hash = "sha256-5tz1FItH9AvZhJjka8i5Kz22yf/tEmRPkDhz6iswZzc=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
@@ -81,7 +81,7 @@ buildGoModule {
       --replace-fail '@basepath@' "$out"
   '';
 
-  vendorHash = "sha256-Zt3We+Ai8oEqof2eQvcaIkocH85goeldmPf4mmDX17o=";
+  vendorHash = "sha256-Coq8GtaIS7ClmOTFw6PSgGDFW/CpGpKPvXgNw8qz3Hs=";
 
   nativeBuildInputs = [
     wails
@@ -114,12 +114,8 @@ buildGoModule {
       icon = "gui-for-clash";
       genericName = "GUI.for.Clash";
       desktopName = "GUI.for.Clash";
-      categories = [
-        "Network"
-      ];
-      keywords = [
-        "Proxy"
-      ];
+      categories = [ "Network" ];
+      keywords = [ "Proxy" ];
     })
   ];
 
