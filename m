From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] resumed: 4.1.0 -> 6.0.0
Date: Tue, 15 Jul 2025 10:53:29 +0000
Message-ID: <425386.patch.523def98c434@nixpkgs.nixlore.dev>
In-Reply-To: <425386@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386/commits/523def98c4340341cc55f849f95dfe69241e0f03
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* manually run the update script
* skip puppeteer download to fix build
* set up puppeteer for "resumed export"
---
 pkgs/by-name/re/resumed/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
index 1139afd959e9..0e1a95679313 100644
--- a/pkgs/by-name/re/resumed/package.nix
+++ b/pkgs/by-name/re/resumed/package.nix
@@ -3,20 +3,32 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
+  chromium,
 }:
 
 buildNpmPackage rec {
   pname = "resumed";
-  version = "4.1.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "rbardini";
     repo = "resumed";
     rev = "v${version}";
-    hash = "sha256-kDv6kOVY8IfztmLeby2NgB5q0DtP1ajMselvr1EDQJ8=";
+    hash = "sha256-K9F6ZxtqAQSc5Dqeoysish+xeRqDcDG/6Ynx7bTJfl8=";
   };
 
-  npmDepsHash = "sha256-7Wdf8NaizgIExeX+Kc8wn5f20al0bnxRpFoPy6p40jw=";
+  npmDepsHash = "sha256-UElS1pEzPv0FnvMGCnqEFBi7JzE8QWRFynkAPHy35FY=";
+
+  dontNpmPrune = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/resumed \
+      --set PUPPETEER_EXECUTABLE_PATH ${lib.getExe chromium}
+  '';
+
+  env = {
+    PUPPETEER_SKIP_DOWNLOAD = true;
+  };
 
   passthru.updateScript = nix-update-script { };
 
