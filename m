From: "Supa" <36031171+0Supa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chatterino2: enable gitUpdater script
Date: Tue, 15 Apr 2025 10:23:25 +0000
Message-ID: <398826.patch.3eafda9b5e55@nixpkgs.nixlore.dev>
In-Reply-To: <398826@nixpkgs.nixlore.dev>
References: <398826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398826/commits/3eafda9b5e557941448d0e754059d1b1fe6c25fc
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino2/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index cd22b02ec183..e7c7d84c5dcb 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -2,7 +2,7 @@
   lib,
   callPackage,
   fetchFromGitHub,
-  nix-update-script,
+  gitUpdater,
   boost186,
 }:
 
@@ -24,7 +24,10 @@
 
       passthru = {
         buildChatterino = args: callPackage ./common.nix args;
-        updateScript = nix-update-script { };
+        updateScript = gitUpdater {
+          rev-prefix = "v";
+          ignoredVersions = "beta";
+        };
       };
 
       meta = {
