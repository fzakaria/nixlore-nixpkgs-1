From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maven_4: add passthru.updateScript
Date: Fri, 11 Dec 2026 17:50:14 +0000
Message-ID: <600934.patch.3b29a614cf7d@nixpkgs.nixlore.dev>
In-Reply-To: <600934@nixpkgs.nixlore.dev>
References: <600934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600934/commits/3b29a614cf7dee8df9f151f8331f824fbc669821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the GitHub atom feed to identify new releases.
Requires unstable version flag, because 4.x-rc releases are
marked as prereleases in GitHub which excludes them from the
GitHub release atom feed. Requires a regex to prevent 3.x
releases from matching.

Assisted-By: OpenCode (GLM-5.3-Flash)
(cherry picked from commit a57ba64e758bcd49eeb55ca672b52d962807a746)
---
 pkgs/by-name/ma/maven_4/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ma/maven_4/package.nix b/pkgs/by-name/ma/maven_4/package.nix
index 65bffa442a08..1e9f0367f5ec 100644
--- a/pkgs/by-name/ma/maven_4/package.nix
+++ b/pkgs/by-name/ma/maven_4/package.nix
@@ -4,6 +4,7 @@
   jdk25_headless,
   makeWrapper,
   maven,
+  nix-update-script,
   stdenvNoCC,
   testers,
 }:
@@ -47,6 +48,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Reuse maven's builder so build-maven-package.nix is not duplicated.
     buildMavenPackage = maven.mkBuildMavenPackage finalAttrs.finalPackage;
 
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://github.com/apache/maven"
+        "--use-github-releases"
+        "--version-regex"
+        "maven-(4\\..*)"
+        # required as long as Maven 4 only releases RC versions. Remove once
+        # Maven 4 goes GA
+        "--version=unstable"
+      ];
+    };
+
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
