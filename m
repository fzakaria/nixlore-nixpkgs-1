From: "sirburpalot" <1429516+sirburpalot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] far2l: 2.6.3 -> 2.6.5, fix symlinked executables not working due to improper wrapping
Date: Sun, 22 Jun 2025 14:35:36 +0000
Message-ID: <419004.patch.fe490390a4b1@nixpkgs.nixlore.dev>
In-Reply-To: <419004@nixpkgs.nixlore.dev>
References: <419004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419004/commits/fe490390a4b137149ebb82b8bb00e88d76c705e5
X-GitHub-Login: debushoukun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update far2l to 2.6.5

Also fix the wrapper breaking symlinked executables (far2ledit, far2l_sudoapp, etc). These symlinks rely on argv[0] to determine which command to run, but the wrapper was clobbering it. Now it preserves the original argv[0].
---
 pkgs/by-name/fa/far2l/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 501f360f0493..4c817460ff92 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -43,13 +43,13 @@
 
 stdenv.mkDerivation rec {
   pname = "far2l";
-  version = "2.6.3";
+  version = "2.6.5";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
     rev = "v_${version}";
-    sha256 = "sha256-iWZQpLe+shdepCVOHZDp7QEQoqelbHGRJh09KWb6aD0=";
+    sha256 = "sha256-a/k36O19z/lHnETOGIbTJ7BNAI5zOQxVUSp+nIM08i4=";
   };
 
   nativeBuildInputs = [
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withUCD libuchardet
     ++ lib.optionals withColorer [
       spdlog
-      xercesc
+      libxml2
     ]
     ++ lib.optionals withMultiArc [
       libarchive
@@ -122,7 +122,6 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/far2l \
-      --argv0 $out/bin/far2l \
       --prefix PATH : ${lib.makeBinPath runtimeDeps} \
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
   '';
