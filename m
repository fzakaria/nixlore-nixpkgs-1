From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: 11.19.0 -> 11.19.1
Date: Thu, 10 Oct 2024 11:22:46 +0000
Message-ID: <347716.patch.b0272451081a@nixpkgs.nixlore.dev>
In-Reply-To: <347716@nixpkgs.nixlore.dev>
References: <347716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347716/commits/b0272451081a2bdc1725eea8daaf00b9f613e53e
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.19.0...v11.19.1
Release notes: https://blog.ablaze.one/4541/2024-09-21/

Fixes CVE-2024-9680: https://www.mozilla.org/en-US/security/advisories/mfsa2024-51/#CVE-2024-9680

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/applications/networking/browsers/floorp/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 705f85baac97..04448618d303 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -9,7 +9,7 @@
 
 ((buildMozillaMach rec {
   pname = "floorp";
-  packageVersion = "11.19.0";
+  packageVersion = "11.19.1";
   applicationName = "Floorp";
   binaryName = "floorp";
   branding = "browser/branding/official";
@@ -17,14 +17,14 @@
   allowAddonSideload = true;
 
   # Must match the contents of `browser/config/version.txt` in the source tree
-  version = "128.3.0";
+  version = "128.4.0";
 
   src = fetchFromGitHub {
     owner = "Floorp-Projects";
     repo = "Floorp";
     fetchSubmodules = true;
     rev = "v${packageVersion}";
-    hash = "sha256-Sk7oMegNr01tLC1BXpUuImg03C6lEEhaVTSjISV9xAE=";
+    hash = "sha256-RFJ3aRbLwCf0qaluqImcF9+6frvJbw8QE3jBpxNxFjE=";
   };
 
   extraConfigureFlags = [
@@ -56,9 +56,6 @@
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "floorp";
-    knownVulnerabilities = [
-      "CVE-2024-9680"
-    ];
   };
   tests = [ nixosTests.floorp ];
 }).override {
