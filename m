From: "deftdawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update cope to stop perl when/given deprecated messages
Date: Fri, 15 Dec 2023 04:20:58 +0000
Message-ID: <274361.patch.9ce08b09376e@nixpkgs.nixlore.dev>
In-Reply-To: <274361@nixpkgs.nixlore.dev>
References: <274361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274361/commits/9ce08b09376ecba9f862067081f29c00691fe26f
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes #274352
---
 pkgs/tools/misc/cope/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
index 7e65c854f288..c75634790b64 100644
--- a/pkgs/tools/misc/cope/default.nix
+++ b/pkgs/tools/misc/cope/default.nix
@@ -2,13 +2,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "cope";
-  version = "unstable-2015-01-29";
+  version = "unstable-2023-08-11";
 
   src = fetchFromGitHub {
-    owner = "lotrfan";
+    owner = "deftdawg";
     repo = pname;
-    rev = "0dc82a939a9498ff80caf472841c279dfe03efae";
-    sha256 = "sha256-Tkv26M6YnaUB0nudjKGG482fvUkCobPk0VF1manBCoY=";
+    rev = "b6f3d56dbe49c02c98eaadc763fd6cb35c01933b";
+    sha256 = "sha256-Slno/ke1XaHoIExbFwS3Rs/x1yno6E7rwQeJHpvFahM=";
   };
 
   buildInputs = with perlPackages; [ EnvPath FileShareDir IOPty IOStty ListMoreUtils RegexpCommon RegexpIPv6 ];
@@ -21,7 +21,7 @@ perlPackages.buildPerlPackage rec {
 
   meta = with lib; {
     description = "A colourful wrapper for terminal programs";
-    homepage = "https://github.com/lotrfan/cope";
+    homepage = "https://github.com/deftdawg/cope";
     license = with licenses; [ artistic1 gpl1Plus ];
     maintainers = with maintainers; [ ];
   };
