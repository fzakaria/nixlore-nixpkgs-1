From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmc-utils: unstable-2024-03-07 -> 1.0
Date: Mon, 30 Jun 2025 13:51:04 +0000
Message-ID: <421253.patch.6ce69de6e0c3@nixpkgs.nixlore.dev>
In-Reply-To: <421253@nixpkgs.nixlore.dev>
References: <421253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421253/commits/6ce69de6e0c39808e2b1ff6928d0b4cee7dc7a5f
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmc-utils/package.nix | 34 ++++++++++++---------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/mm/mmc-utils/package.nix b/pkgs/by-name/mm/mmc-utils/package.nix
index 7e197e6bbda5..2312f7ecca8e 100644
--- a/pkgs/by-name/mm/mmc-utils/package.nix
+++ b/pkgs/by-name/mm/mmc-utils/package.nix
@@ -1,37 +1,33 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  unstableGitUpdater,
+  fetchgit,
+  gitUpdater,
+  sparse,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mmc-utils";
-  version = "unstable-2024-03-07";
+  version = "1.0";
 
-  src = fetchzip rec {
-    url = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git/snapshot/mmc-utils-${passthru.rev}.tar.gz";
-    passthru.rev = "e1281d4de9166b7254ba30bb58f9191fc2c9e7fb";
-    sha256 = "/lkcZ/ArdBAStV9usavrbfjULXenqb+h2rbDJzxZjJk=";
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iWLA1psNPUBCPOP393/xnYJ6BEuOcPCEYgymqE06F3Q=";
   };
 
+  nativeBuildInputs = [ sparse ];
+
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
     "prefix=$(out)"
+    "mandir=$(out)/share/man"
   ];
 
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  postInstall = ''
-    mkdir -p $out/share/man/man1
-    cp man/mmc.1 $out/share/man/man1/
-  '';
-
   enableParallelBuilding = true;
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git";
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
   };
 
   meta = with lib; {
@@ -42,4 +38,4 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.dezgeg ];
     platforms = platforms.linux;
   };
-}
+})
