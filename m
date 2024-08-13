From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dirbuster: fix usage with wordlists package
Date: Tue, 13 Aug 2024 23:22:58 +0000
Message-ID: <334496.patch.322a8407df9c@nixpkgs.nixlore.dev>
In-Reply-To: <334496@nixpkgs.nixlore.dev>
References: <334496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334496/commits/322a8407df9c52d6514eed99e7e22780b196e7c2
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirbuster/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
index 59b41efab6ea..6adb0246a7aa 100644
--- a/pkgs/by-name/di/dirbuster/package.nix
+++ b/pkgs/by-name/di/dirbuster/package.nix
@@ -47,9 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r lib/ $out/share/java/lib/
 
     # Copy wordlists
-    mkdir -p $out/share/dirbuster
+    mkdir -p $out/share/{dirbuster,wordlists}
     for f in *.txt; do
       cp $f $out/share/dirbuster/
+      cp $f $out/share/wordlists/
     done
 
     # Extract embedded desktop icon
