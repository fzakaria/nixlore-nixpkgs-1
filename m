From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolve-march-native: use gcc-unwrapped for detection
Date: Fri, 05 Jan 2024 17:15:54 +0000
Message-ID: <278964.patch.4b5a3e373504@nixpkgs.nixlore.dev>
In-Reply-To: <278964@nixpkgs.nixlore.dev>
References: <278964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278964/commits/4b5a3e373504896917100cbfa1a82371cae61a45
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper that is used with the nixos gcc, does remove --march=native,
before handing over to gcc which means that the detection is not useable
out of the box and a user has to manually override the programs gcc with
its --gcc argument to an unwrapped gcc.
This patch does propagate the unwrapped gcc which prints out the actual
result without any customizations.
---
 pkgs/development/tools/resolve-march-native/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/resolve-march-native/default.nix b/pkgs/development/tools/resolve-march-native/default.nix
index cd568d10e17c..bd60578d52d3 100644
--- a/pkgs/development/tools/resolve-march-native/default.nix
+++ b/pkgs/development/tools/resolve-march-native/default.nix
@@ -1,6 +1,6 @@
 { python3Packages
 , fetchFromGitHub
-, gcc
+, gcc-unwrapped
 , lib
 }:
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   # NB: The tool uses gcc at runtime to resolve the -march=native flags
-  propagatedBuildInputs = [ gcc ];
+  propagatedBuildInputs = [ gcc-unwrapped ];
 
   doCheck = true;
 
