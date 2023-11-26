From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nhentai: remove `with lib;`
Date: Sun, 26 Nov 2023 19:18:48 +0000
Message-ID: <270236.patch.4562f4fcfef1@nixpkgs.nixlore.dev>
In-Reply-To: <270236@nixpkgs.nixlore.dev>
References: <270236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270236/commits/4562f4fcfef120b667d62bebe7449940ef16d4a0
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nhentai/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
index db0f7028415b..1f9fdcf48ccb 100644
--- a/pkgs/applications/misc/nhentai/default.nix
+++ b/pkgs/applications/misc/nhentai/default.nix
@@ -6,6 +6,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "nhentai";
   version = "0.5.3";
+
   src = fetchFromGitHub {
     owner = "RicterZ";
     repo = pname;
@@ -26,11 +27,11 @@ python3Packages.buildPythonApplication rec {
     future
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/RicterZ/nhentai";
     description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "nhentai";
   };
 }
