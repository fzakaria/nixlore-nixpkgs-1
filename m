From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] defold: inline defold license
Date: Mon, 17 Mar 2025 22:56:02 +0000
Message-ID: <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/785ee2d817314d4fee01558336803b7c7af2f35b
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                   | 7 -------
 pkgs/by-name/de/defold/package.nix | 9 ++++++++-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d60178ee0501..44fca61afbbd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -445,13 +445,6 @@ lib.mapAttrs mkLicense ({
     fullName = "curl License";
   };
 
-  defold = {
-    fullName = "Defold License";
-    url = "https://defold.com/license";
-    free = false;
-    redistributable = true;
-  };
-
   doc = {
     spdxId = "DOC";
     fullName = "DOC License";
diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index f4b0d57442fa..056e33245e32 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -78,7 +78,14 @@ buildFHSEnv {
     description = "Game engine for development of desktop, mobile and web games";
     homepage = "https://github.com/defold/defold";
     mainProgram = "Defold";
-    license = with lib.licenses; [ defold ];
+    license = [
+      {
+        fullName = "Defold License";
+        url = "https://defold.com/license";
+        free = false;
+        redistributable = true;
+      }
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ musjj ];
