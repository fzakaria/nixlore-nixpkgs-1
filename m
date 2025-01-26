From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox, thunderbird: throw a hint to use -unwrapped on Darwin
Date: Sun, 26 Jan 2025 01:02:46 +0000
Message-ID: <376849.patch.0fb51ff90f82@nixpkgs.nixlore.dev>
In-Reply-To: <376849@nixpkgs.nixlore.dev>
References: <376849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376849/commits/0fb51ff90f821554f0fa34ddbc39d0643e50166a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #366581
---
 .../applications/networking/browsers/firefox/wrapper.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 4ac17322e2b2..58d330feb109 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -26,8 +26,9 @@
 browser:
 
 let
+  appName = browser.binaryName or (lib.getName browser);
   wrapper =
-    { applicationName ? browser.binaryName or (lib.getName browser)
+    { applicationName ? appName
     , pname ? applicationName
     , version ? lib.getVersion browser
     , desktopName ? # applicationName with first letter capitalized
@@ -472,4 +473,8 @@ let
         platforms = lib.lists.remove lib.platforms.darwin browser.meta.platforms;
       };
     });
-in lib.makeOverridable wrapper
+in
+  if stdenv.isDarwin then
+    throw "Wrapped app is not supported on MacOS. Use ${appName}-unwrapped instead."
+  else
+    lib.makeOverridable wrapper
