From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badkeys: 0.0.11 -> 0.0.12
Date: Mon, 16 Sep 2024 20:39:25 +0000
Message-ID: <342393.patch.5a6b0f8ed790@nixpkgs.nixlore.dev>
In-Reply-To: <342393@nixpkgs.nixlore.dev>
References: <342393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342393/commits/5a6b0f8ed7907525ab403b093639b5ecd79db04c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/badkeys/badkeys/compare/refs/tags/v0.0.11...v0.0.12

Changelog: https://github.com/badkeys/badkeys/releases/tag/v0.0.12
---
 pkgs/by-name/ba/badkeys/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 9ccf2588deef..8dd4c5a0453c 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -3,16 +3,17 @@
   fetchFromGitHub,
   python3Packages,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "badkeys";
-  version = "0.0.11";
+  version = "0.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "badkeys";
     repo = "badkeys";
     rev = "refs/tags/v${version}";
-    hash = "sha256-VfkJeHEdvRc0Khf/C7ZUNpjd6t+hUULCTXXY80rs4Ko=";
+    hash = "sha256-LFoB/ZHIMRpN/eHg3x8HCxNbMKclf2SJSDPk33OIil8=";
   };
 
   build-system = with python3Packages; [
@@ -38,8 +39,8 @@ python3Packages.buildPythonApplication rec {
     description = "Tool to find common vulnerabilities in cryptographic public keys";
     homepage = "https://badkeys.info/";
     changelog = "https://github.com/badkeys/badkeys/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
-    mainProgram = "badkeys";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "badkeys";
   };
 }
