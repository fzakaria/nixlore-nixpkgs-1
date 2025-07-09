From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapscii: unbreak
Date: Wed, 09 Jul 2025 16:17:33 +0000
Message-ID: <423827.patch.ccefe44c18ae@nixpkgs.nixlore.dev>
In-Reply-To: <423827@nixpkgs.nixlore.dev>
References: <423827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423827/commits/ccefe44c18ae2a618e71492d3477b48da706f3f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noBrokenSymlinks failed during the fixupPhase.

Co-authored-by: Arne Keller <arne.keller@posteo.de>
(cherry picked from commit 3d1f64acc6b5fa986ca09b979cc7f8354c4fd60c)
---
 pkgs/by-name/ma/mapscii/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mapscii/package.nix b/pkgs/by-name/ma/mapscii/package.nix
index 1fb76d1b3f1c..b8b83539218a 100644
--- a/pkgs/by-name/ma/mapscii/package.nix
+++ b/pkgs/by-name/ma/mapscii/package.nix
@@ -18,6 +18,11 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  # remove broken links to build tools
+  postInstall = ''
+    rm -r $out/lib/node_modules/mapscii/node_modules/.bin
+  '';
+
   meta = with lib; {
     description = "MapSCII is a Braille & ASCII world map renderer for your console";
     homepage = "https://github.com/rastapasta/mapscii";
