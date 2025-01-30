From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] firefox: remove use of passthru.applicationName in wrapper code
Date: Thu, 30 Jan 2025 01:41:23 +0000
Message-ID: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863/commits/e04cba723699d9090b436d84d35d0983b0b01565
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index bd28a3abdd12..0485329544a5 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -25,7 +25,7 @@ browser:
 let
   isDarwin = stdenv.hostPlatform.isDarwin;
   wrapper =
-    { applicationName ? browser.binaryName or (lib.getName browser) # Note: this is actually *binary* name and is different from browser.passthru.applicationName, which is *app* name!
+    { applicationName ? browser.binaryName or (lib.getName browser) # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
     , pname ? applicationName
     , version ? lib.getVersion browser
     , nameSuffix ? ""
@@ -164,7 +164,7 @@ let
         name = launcherName;
         exec = "${launcherName} --name ${wmClass} %U";
         inherit icon;
-        desktopName = browser.passthru.applicationName;
+        desktopName = browser.applicationName;
         startupNotify = true;
         startupWMClass = wmClass;
         terminal = false;
@@ -280,7 +280,7 @@ let
       ]) allNativeMessagingHosts);
 
       buildCommand = let
-        appPath = "Applications/${browser.passthru.applicationName}.app";
+        appPath = "Applications/${browser.applicationName}.app";
         executablePrefix = if isDarwin then "${appPath}/Contents/MacOS" else "bin";
         executablePath="${executablePrefix}/${applicationName}";
         finalBinaryPath = "${executablePath}" + lib.optionalString (!isDarwin) "${nameSuffix}";
