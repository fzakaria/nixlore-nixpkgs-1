From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] floorp: 11.16.0 -> 11.17.5
Date: Thu, 22 Aug 2024 13:35:22 +0000
Message-ID: <336543.patch.0483022561b5@nixpkgs.nixlore.dev>
In-Reply-To: <336543@nixpkgs.nixlore.dev>
References: <336543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336543/commits/0483022561b5bd3235a791626c34ae1616cebe03
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://blog.ablaze.one/4464/2024-08-01/
Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.16.0...v11.17.5

Also, explicitly setting the Python version is no longer required now,
so drop that.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit e8d2fd01861577a84cdbf357c6289aa3be746b05)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index b29d1717905b..00021c5fdb34 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -8,7 +8,7 @@
 
 ((buildMozillaMach rec {
   pname = "floorp";
-  packageVersion = "11.16.0";
+  packageVersion = "11.17.5";
   applicationName = "Floorp";
   binaryName = "floorp";
   branding = "browser/branding/official";
@@ -16,14 +16,14 @@
   allowAddonSideload = true;
 
   # Must match the contents of `browser/config/version.txt` in the source tree
-  version = "115.15.0";
+  version = "128.1.0";
 
   src = fetchFromGitHub {
     owner = "Floorp-Projects";
     repo = "Floorp";
     fetchSubmodules = true;
     rev = "v${packageVersion}";
-    hash = "sha256-bmB88EIc5S/EYZXiQ5Dc+LjcGB4dlwKRBBV0T0ln88E=";
+    hash = "sha256-8uONEMQI801c9txDa1ZmHQE8xQCViAJbTkxtgYRmUDE=";
   };
 
   extraConfigureFlags = [
@@ -64,7 +64,6 @@
   enableOfficialBranding = false;
   googleAPISupport = true;
   mlsAPISupport = true;
-  python3 = python311;
 }).overrideAttrs (prev: {
   MOZ_DATA_REPORTING = "";
   MOZ_TELEMETRY_REPORTING = "";
