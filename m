From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] badkeys: add version test
Date: Fri, 14 Feb 2025 19:28:57 +0000
Message-ID: <382121.patch.400331a01d9e@nixpkgs.nixlore.dev>
In-Reply-To: <382121@nixpkgs.nixlore.dev>
References: <382121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382121/commits/400331a01d9e42637e27895f6b6454617f48d64d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6f6d0bdaa35185f16199fb6996e9250b825bb0f)
---
 pkgs/by-name/ba/badkeys/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 7b9ef6cb21f9..4035dc26541a 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  badkeys,
   fetchFromGitHub,
   python3Packages,
+  testers,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -35,6 +37,10 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "badkeys" ];
 
+  passthru = {
+    tests.version = testers.testVersion { package = badkeys; };
+  };
+
   meta = {
     description = "Tool to find common vulnerabilities in cryptographic public keys";
     homepage = "https://badkeys.info/";
