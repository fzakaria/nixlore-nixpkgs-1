From: "iosmanthus" <myosmanthustree@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make env VITE_FIREBASE_CONFIG more readable
Date: Mon, 28 Oct 2024 07:49:59 +0000
Message-ID: <351831.patch.2c1ccda6a6a4@nixpkgs.nixlore.dev>
In-Reply-To: <351831@nixpkgs.nixlore.dev>
References: <351831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351831/commits/2c1ccda6a6a4567d2982afb6df29f52efb3541b6
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: iosmanthus <myosmanthustree@gmail.com>
---
 pkgs/by-name/fo/follow/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
index 586d407871f8..e59bc1015a07 100644
--- a/pkgs/by-name/fo/follow/package.nix
+++ b/pkgs/by-name/fo/follow/package.nix
@@ -46,9 +46,15 @@ stdenv.mkDerivation rec {
     VITE_SENTRY_DSN = "https://e5bccf7428aa4e881ed5cb713fdff181@o4507542488023040.ingest.us.sentry.io/4507570439979008";
     VITE_OPENPANEL_CLIENT_ID = "0e477ab4-d92d-4d6e-b889-b09d86ab908e";
     VITE_OPENPANEL_API_URL = "https://openpanel.follow.is/api";
-    VITE_FIREBASE_CONFIG = ''
-      {"apiKey":"AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk","authDomain":"follow-428106.firebaseapp.com","projectId":"follow-428106","storageBucket":"follow-428106.appspot.com","messagingSenderId":"194977404578","appId"":"1:194977404578:web:1920bb0c9ea5e2373669fb","measurementId":"G-SJE57D4F14"}
-    '';
+    VITE_FIREBASE_CONFIG = builtins.toJSON {
+      apiKey = "AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk";
+      authDomain = "follow-428106.firebaseapp.com";
+      projectId = "follow-428106";
+      storageBucket = "follow-428106.appspot.com";
+      messagingSenderId = "194977404578";
+      appId = "1:194977404578:web:1920bb0c9ea5e2373669fb";
+      measurementId = "G-SJE57D4F14";
+    };
   };
 
   desktopItem = makeDesktopItem {
