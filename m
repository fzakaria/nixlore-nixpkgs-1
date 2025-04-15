From: "Supa" <36031171+0Supa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chatterino7: enable gitUpdater script
Date: Tue, 15 Apr 2025 10:23:26 +0000
Message-ID: <398826.patch.1bdd049560f1@nixpkgs.nixlore.dev>
In-Reply-To: <398826@nixpkgs.nixlore.dev>
References: <398826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398826/commits/1bdd049560f19d7a6edcf902957d1d1adeeb1dbe
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino7/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index 3bff23f94c4c..3673d8022322 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -2,7 +2,7 @@
   lib,
   chatterino2,
   fetchFromGitHub,
-  nix-update-script,
+  gitUpdater,
   boost186,
 }:
 
@@ -23,7 +23,10 @@
         fetchSubmodules = true;
       };
 
-      passthru.updateScript = nix-update-script { };
+      passthru.updateScript = gitUpdater {
+        rev-prefix = "v";
+        ignoredVersions = "beta";
+      };
 
       meta = {
         description = "Chat client for Twitch chat";
