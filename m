From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] resumed: fix version, add version test
Date: Tue, 15 Jul 2025 10:53:31 +0000
Message-ID: <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
In-Reply-To: <425386@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386/commits/c10240429b3a15b29f9b9be2c983d8fbdcdcb6a8
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resumed/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
index d11e08c4e724..7006aa5f8151 100644
--- a/pkgs/by-name/re/resumed/package.nix
+++ b/pkgs/by-name/re/resumed/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
+  testers,
   chromium,
 }:
 
@@ -19,6 +20,10 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-UElS1pEzPv0FnvMGCnqEFBi7JzE8QWRFynkAPHy35FY=";
 
+  postPatch = ''
+    sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
+  '';
+
   dontNpmPrune = true;
 
   postInstall = ''
@@ -30,7 +35,13 @@ buildNpmPackage (finalAttrs: {
     PUPPETEER_SKIP_DOWNLOAD = true;
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit (finalAttrs) version;
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Lightweight JSON Resume builder, no-frills alternative to resume-cli";
