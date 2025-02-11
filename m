From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] badkeys: add version test
Date: Tue, 11 Feb 2025 07:14:16 +0000
Message-ID: <381089.patch.c6f6d0bdaa35@nixpkgs.nixlore.dev>
In-Reply-To: <381089@nixpkgs.nixlore.dev>
References: <381089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381089/commits/c6f6d0bdaa35185f16199fb6996e9250b825bb0f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
