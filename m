From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openai: disable inline-snapshot updates
Date: Sat, 05 Jul 2025 14:34:33 +0000
Message-ID: <422721.patch.389d5cc657b4@nixpkgs.nixlore.dev>
In-Reply-To: <422721@nixpkgs.nixlore.dev>
References: <422721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422721/commits/389d5cc657b40eca7b4005e9473663bd68c60c1f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors out when xdist is enbaled at the same time.
---
 pkgs/development/python-modules/openai/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index b42f78606cc1..c25a3d402217 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -120,8 +120,6 @@ buildPythonPackage rec {
 
   pytestFlags = [
     "-Wignore::DeprecationWarning"
-    # snapshot mismatches
-    "--inline-snapshot=update"
   ];
 
   disabledTests =
