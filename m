From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] riffdiff: use best practices
Date: Fri, 01 Nov 2024 17:14:28 +0000
Message-ID: <352930.patch.67dee65a8724@nixpkgs.nixlore.dev>
In-Reply-To: <352930@nixpkgs.nixlore.dev>
References: <352930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352930/commits/67dee65a8724f2b76d9c37c6761ded9ce96d7203
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffdiff/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index 3e5474d229d5..939705da864b 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
+  riffdiff,
+  testers,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -11,17 +14,23 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "walles";
     repo = "riff";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-IdYQ8vD3ZIzqdNY4JtR8f2huV/DWOhV8FUn7tuRe7IQ=";
   };
 
   cargoHash = "sha256-1on4CTstEvjNLtk1RG6dcNl0XhaPYAy+U0DYn/aVzEg=";
 
-  meta = with lib; {
+  passthru = {
+    tests.version = testers.testVersion { package = riffdiff; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Diff filter highlighting which line parts have changed";
     homepage = "https://github.com/walles/riff";
-    license = licenses.mit;
-    maintainers = with maintainers; [ johnpyp ];
+    changelog = "https://github.com/walles/riff/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnpyp ];
     mainProgram = "riff";
   };
 }
