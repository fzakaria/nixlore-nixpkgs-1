From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firebase-tools: Add update script
Date: Tue, 11 Mar 2025 20:35:27 +0000
Message-ID: <389077.patch.6611d4181934@nixpkgs.nixlore.dev>
In-Reply-To: <389077@nixpkgs.nixlore.dev>
References: <389077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389077/commits/6611d418193473a44a6a1fd350d3c27675ebca21
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 3d1a9888d779..92a56aa56bfb 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   python3,
   xcbuild,
+  nix-update-script,
 }:
 buildNpmPackage rec {
   pname = "firebase-tools";
@@ -35,6 +36,8 @@ buildNpmPackage rec {
     PUPPETEER_SKIP_DOWNLOAD = true;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/firebase/firebase-tools/blob/v${version}/CHANGELOG.md";
     description = "Manage, and deploy your Firebase project from the command line";
