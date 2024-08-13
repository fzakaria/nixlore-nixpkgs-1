From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dirbuster: symlink multiple wordlist dirs
Date: Tue, 13 Aug 2024 23:22:59 +0000
Message-ID: <334496.patch.b412803d7c56@nixpkgs.nixlore.dev>
In-Reply-To: <334496@nixpkgs.nixlore.dev>
References: <334496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334496/commits/b412803d7c5633f5c68fc670cb33d30cb85b5440
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirbuster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
index 6adb0246a7aa..7010d8eab778 100644
--- a/pkgs/by-name/di/dirbuster/package.nix
+++ b/pkgs/by-name/di/dirbuster/package.nix
@@ -47,11 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r lib/ $out/share/java/lib/
 
     # Copy wordlists
-    mkdir -p $out/share/{dirbuster,wordlists}
+    mkdir -p $out/share/wordlists/
     for f in *.txt; do
-      cp $f $out/share/dirbuster/
       cp $f $out/share/wordlists/
     done
+    ln -s $out/share/wordlists/ $out/share/dirbuster
 
     # Extract embedded desktop icon
     mkdir -p $out/share/pixmaps
