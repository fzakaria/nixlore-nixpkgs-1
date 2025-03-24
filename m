From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/factorio: allow for external token file as a substitute for token string
Date: Mon, 24 Mar 2025 16:32:39 +0000
Message-ID: <392769.patch.3deb95c34560@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769/commits/3deb95c34560ce0bcdf11e4fb003a8f1fdcf5a5e
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 917c7a2bfb3a..69a7a8801db2 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -24,6 +24,7 @@
   versionsJson ? ./versions.json,
   username ? "",
   token ? "", # get/reset token at https://factorio.com/profile
+  tokenFile ? null, # Only use this over the one above it if you use flakes, don't want your token in the store (most of the time) AND the file isn't part of your configuration. Afterwards, GC to remove your token off the store.
   experimental ? false, # true means to always use the latest branch
   ...
 }@args:
@@ -34,6 +35,8 @@ assert
   || releaseType == "demo"
   || releaseType == "expansion";
 
+assert lib.typeOf tokenFile == "path" || tokenFile == null;
+
 let
 
   inherit (lib) importJSON;
@@ -65,6 +68,8 @@ let
         };
       }
 
+      *The correct username associated to the token is also required*
+
       Alternatively, instead of providing the username+token, you may manually
       download the release through https://factorio.com/download , then add it to
       the store using e.g.:
@@ -142,7 +147,12 @@ let
             (_: {
               # This preHook hides the credentials from /proc
               preHook =
-                if username != "" && token != "" then
+                if username != "" && tokenFile != null then
+                  ''
+                    echo -n "${username}"   >username
+                    echo -n "${(lib.removeSuffix "\n" (lib.readFile tokenFile))}"  >token
+                  ''
+                else if username != "" && token != "" then
                   ''
                     echo -n "${username}" >username
                     echo -n "${token}"    >token
