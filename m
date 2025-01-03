From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fheroes2: 1.1.4 -> 1.1.5
Date: Fri, 03 Jan 2025 06:36:02 +0000
Message-ID: <370515.patch.da290cffc5f4@nixpkgs.nixlore.dev>
In-Reply-To: <370515@nixpkgs.nixlore.dev>
References: <370515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370515/commits/da290cffc5f41da170516191e1f84ef0d5efbd3c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the location of a built executable.

Changes: https://github.com/ihhub/fheroes2/releases/tag/1.1.5
---
 pkgs/by-name/fh/fheroes2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fh/fheroes2/package.nix b/pkgs/by-name/fh/fheroes2/package.nix
index 18ba08a60e56..10af267396fb 100644
--- a/pkgs/by-name/fh/fheroes2/package.nix
+++ b/pkgs/by-name/fh/fheroes2/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fheroes2";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "ihhub";
     repo = "fheroes2";
     rev = version;
-    hash = "sha256-hgFOXAxbCpG3lHWyX6gE/aGJ1A/QymWHMmRwta997+Q=";
+    hash = "sha256-Iy7aDC2IRwaNcX+hqtlKNDdOC8WCIlCxfNVeMRK6KP4=";
   };
 
   nativeBuildInputs = [ imagemagick ];
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 $PWD/src/dist/fheroes2 $out/bin/fheroes2
+    install -Dm755 $PWD/src/dist/fheroes2/fheroes2 $out/bin/fheroes2
 
     install -Dm644 -t $out/share/fheroes2/files/lang $PWD/files/lang/*.mo
     install -Dm644 -t $out/share/fheroes2/files/data $PWD/files/data/resurrection.h2d
