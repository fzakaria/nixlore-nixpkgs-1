From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tk-9_0: Fix missing symlink
Date: Fri, 27 Jun 2025 19:01:57 +0000
Message-ID: <420609.patch.68559e3b87aa@nixpkgs.nixlore.dev>
In-Reply-To: <420609@nixpkgs.nixlore.dev>
References: <420609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420609/commits/68559e3b87aa7036e2119c3bc47f49b271733989
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On version 9 and on, also include the tcl version in the library filename

Co-authored-by: Francesco Gazzetta <fgaz@fgaz.me>
(cherry picked from commit d3b9a9ba3d4e3a39cd3913ea35d2dfaafac33b7f)
---
 pkgs/development/libraries/tk/generic.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index f5331c6fdaa1..5a010c7b12bd 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -38,10 +38,15 @@ tcl.mkTclDerivation {
   '';
 
   postInstall =
+    let
+      # From version 9, the tcl version is included in the lib filename
+      libtclstring = lib.optionalString (lib.versionAtLeast tcl.version "9.0") "tcl${lib.versions.major tcl.version}";
+      libfile = "$out/lib/lib${libtclstring}tk${tcl.release}${stdenv.hostPlatform.extensions.sharedLibrary}";
+    in
     ''
       ln -s $out/bin/wish* $out/bin/wish
       cp ../{unix,generic}/*.h $out/include
-      ln -s $out/lib/libtk${tcl.release}${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libtk${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s ${libfile} $out/lib/libtk${stdenv.hostPlatform.extensions.sharedLibrary}
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
       cp ../macosx/*.h $out/include
