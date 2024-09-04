From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cpu-x: add version test
Date: Wed, 04 Sep 2024 03:12:53 +0000
Message-ID: <339400.patch.c1a0bc43be51@nixpkgs.nixlore.dev>
In-Reply-To: <339400@nixpkgs.nixlore.dev>
References: <339400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339400/commits/c1a0bc43be51452938f8b88275eae420524ab7f9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9cd5d1183c001d9766b4189d1ccc370efd742d49)
---
 pkgs/by-name/cp/cpu-x/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index d4ab11c1e537..372ebbce2a50 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  testers,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -87,6 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  passthru = {
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+    };
+  };
+
   meta = {
     description = "Free software that gathers information on CPU, motherboard and more";
     mainProgram = "cpu-x";
