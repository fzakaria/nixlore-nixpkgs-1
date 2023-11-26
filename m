From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] mmdebstrap: convert to installManPage
Date: Sun, 26 Nov 2023 10:24:23 +0000
Message-ID: <270095.patch.1523a9e52245@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/1523a9e5224588d40e1422bfb05a405f58bcaba0
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdebstrap/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
index 3aff09371702..924abbba54ed 100644
--- a/pkgs/by-name/mm/mmdebstrap/package.nix
+++ b/pkgs/by-name/mm/mmdebstrap/package.nix
@@ -4,6 +4,7 @@
 
 , glibc
 , help2man
+, installShellFiles
 , makeWrapper
 , patsh
 
@@ -38,6 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     glibc
     help2man
+    installShellFiles
     makeWrapper
     patsh
   ];
@@ -68,10 +70,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mv mmdebstrap-autopkgtest-build-qemu $out/bin/
     mv tarfilter $out/bin/mmtarfilter
 
-    mkdir -p $out/man/man1/
-    mv mmdebstrap.1 $out/man/man1/
-    mv mmdebstrap-autopkgtest-build-qemu.1 $out/man/man1/
-    mv tarfilter.1 $out/man/man1/mmtarfilter.1
+    installManPage *.1
 
     mkdir -p $out/lib/apt/solvers/
     mv proxysolver $out/lib/apt/solvers/mmdebstrap-dump-solution
