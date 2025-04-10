From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cagebreak: use finalAttrs pattern
Date: Thu, 10 Apr 2025 19:24:56 +0000
Message-ID: <397785.patch.c152fcfd6cc9@nixpkgs.nixlore.dev>
In-Reply-To: <397785@nixpkgs.nixlore.dev>
References: <397785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397785/commits/c152fcfd6cc9f5bacc440473a0849692168df1b7
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/ca/cagebreak/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index 0e0c87db4530..5dbc8e013376 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -26,14 +26,14 @@
   wlroots_0_18,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cagebreak";
   version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "project-repo";
-    repo = pname;
-    rev = version;
+    repo = "cagebreak";
+    tag = finalAttrs.version;
     hash = "sha256-eJLYv9CalBTOQEOMRg/5ctHByrkA44pfS7K3H4XTdSc=";
   };
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dman-pages=true"
-    "-Dversion_override=${version}"
+    "-Dversion_override=${finalAttrs.version}"
     "-Dxwayland=${lib.boolToString withXwayland}"
   ];
 
@@ -89,9 +89,9 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ berbiche ];
     platforms = platforms.linux;
-    changelog = "https://github.com/project-repo/cagebreak/blob/${version}/Changelog.md";
+    changelog = "https://github.com/project-repo/cagebreak/blob/${finalAttrs.version}/Changelog.md";
     mainProgram = "cagebreak";
   };
 
   passthru.tests.basic = nixosTests.cagebreak;
-}
+})
