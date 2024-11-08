From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "biopython: fix eval"
Date: Fri, 08 Nov 2024 09:32:38 +0000
Message-ID: <354437.patch.220c6d0879f9@nixpkgs.nixlore.dev>
In-Reply-To: <354437@nixpkgs.nixlore.dev>
References: <354437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354437/commits/220c6d0879f9bdf9c54901ec43809717119c7f2d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 74ae5abbf1bccee90e13997fa68a2664a6a48bcd.
---
 pkgs/development/python-modules/biopython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 2a3d3d0b86e3..900c3f019f28 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "biopython";
     repo = "biopython";
-    rev = "refs/tags/biopython-${lib.replaceStrings [ "." ] [ "" ] version}";
+    rev = "refs/tags/biopython-${lib.replaceChars [ "." ] [ "" ] version}";
     hash = "sha256-zXUB/AkWc/cY9M02WheSvXjT/nwM+lGXfXgCcWfu0G4=";
   };
 
