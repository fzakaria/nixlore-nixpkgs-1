From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icmake: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 19:39:41 +0000
Message-ID: <598075.patch.1048af87c8c6@nixpkgs.nixlore.dev>
In-Reply-To: <598075@nixpkgs.nixlore.dev>
References: <598075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598075/commits/1048af87c8c69bc76ec3fbef8bcd7bcae6d6da8d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205193941.lWWGDAYSsIE-5L-v3GtSmwffuWI0-Yo55_KMZ_F1hv4@z>

---
 pkgs/by-name/ic/icmake/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
index 41524d71eafa..6c870a6e5172 100644
--- a/pkgs/by-name/ic/icmake/package.nix
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -12,12 +12,15 @@ stdenv.mkDerivation (finalAttrs: {
   version = "9.03.01";
 
   src = fetchFromGitLab {
-    hash = "sha256-XqIwIqgqVuKpee9F0kQue4tbKWh9iXUlxGJDwJNRIBc=";
-    rev = finalAttrs.version;
-    repo = "icmake";
     owner = "fbb-git";
+    repo = "icmake";
+    tag = finalAttrs.version;
+    hash = "sha256-XqIwIqgqVuKpee9F0kQue4tbKWh9iXUlxGJDwJNRIBc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   setSourceRoot = ''
     sourceRoot=$(echo */icmake)
   '';
@@ -27,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     patchShebangs ./
-    substituteInPlace INSTALL.im --replace "usr/" ""
+    substituteInPlace INSTALL.im --replace-fail "usr/" ""
   '';
 
   buildPhase = ''
