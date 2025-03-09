From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doing: modernize
Date: Sun, 09 Mar 2025 19:21:18 +0000
Message-ID: <388509.patch.d6f48748f359@nixpkgs.nixlore.dev>
In-Reply-To: <388509@nixpkgs.nixlore.dev>
References: <388509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388509/commits/d6f48748f3591ecf1ca9ccd579d8d6a6cf5f4f73
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doing/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/do/doing/package.nix b/pkgs/by-name/do/doing/package.nix
index 5136966d40c4..a1cb929a74ce 100644
--- a/pkgs/by-name/do/doing/package.nix
+++ b/pkgs/by-name/do/doing/package.nix
@@ -1,20 +1,18 @@
 {
   lib,
-  bundlerEnv,
-  ruby,
+  bundlerApp,
   bundlerUpdateScript,
 }:
 
-bundlerEnv {
+bundlerApp {
   pname = "doing";
-  version = (import ./gemset.nix).doing.version;
+  exes = lib.singleton "doing";
 
-  inherit ruby;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "doing";
 
-  meta = with lib; {
+  meta = {
     description = "Command line tool for keeping track of what you’re doing and tracking what you’ve done";
     longDescription = ''
       doing is a basic CLI for adding and listing "what was I doing" reminders
@@ -22,12 +20,12 @@ bundlerEnv {
       sections/categories and flexible output formatting.
     '';
     homepage = "https://brettterpstra.com/projects/doing/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       ktf
       nicknovitski
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     mainProgram = "doing";
   };
 }
