From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Editing: Adhering to repo conventions
Date: Tue, 08 Jul 2025 14:41:09 +0000
Message-ID: <423498.patch.82b5eb525667@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/82b5eb525667aa5bc7ea4381cd0bb3fe96bd45c8
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index 1434d8973037..2749b17f08f9 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -13,10 +13,9 @@
   gitUpdater,
   ...
 }:
-
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
-  version = "0.1.9-nightly.250708.137ffec3";
+  version = "0.1.9-unstable-25-07-08";
 
   src = fetchFromGitHub {
     owner = "google-gemini";
@@ -60,16 +59,13 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-
-
-
-   passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {};
 
   meta = {
     description = "AI agent that brings the power of Gemini directly into your terminal";
     homepage = "https://github.com/google-gemini/gemini-cli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ donteatoreo ];
+    maintainers = with lib.maintainers; [donteatoreo];
     platforms = lib.platforms.all;
     mainProgram = "gemini";
   };
