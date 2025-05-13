From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: remove android cruft
Date: Tue, 13 May 2025 06:46:00 +0000
Message-ID: <406682.patch.9d3c069cbda4@nixpkgs.nixlore.dev>
In-Reply-To: <406682@nixpkgs.nixlore.dev>
References: <406682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406682/commits/9d3c069cbda429268453099a0647cf4c26e9e0f8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These used legacy names for Android SDK and NDK versions, so now we can
do away with them.
---
 lib/systems/default.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index eab2561678e3..cf3f335eb7d4 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -352,21 +352,9 @@ let
             else
               null;
 
-          # Remove before 25.05
-          androidSdkVersion =
-            if (args ? sdkVer && !args ? androidSdkVersion) then
-              throw "For android `sdkVer` has been renamed to `androidSdkVersion`"
-            else if (args ? androidSdkVersion) then
-              args.androidSdkVersion
-            else
-              null;
-          androidNdkVersion =
-            if (args ? ndkVer && !args ? androidNdkVersion) then
-              throw "For android `ndkVer` has been renamed to `androidNdkVersion`"
-            else if (args ? androidSdkVersion) then
-              args.androidNdkVersion
-            else
-              null;
+          # Handle Android SDK and NDK versions.
+          androidSdkVersion = args.androidSdkVersion or null;
+          androidNdkVersion = args.androidNdkVersion or null;
         }
         // (
           let
