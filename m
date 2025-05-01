From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sx: fix cross patching
Date: Thu, 01 May 2025 00:29:20 +0000
Message-ID: <403184.patch.8ad110ac304a@nixpkgs.nixlore.dev>
In-Reply-To: <403184@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184/commits/8ad110ac304aa196eebfb3e909ca69fcb79720f8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sx/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
index 5bbb60e52aba..0bd42715c42e 100644
--- a/pkgs/by-name/sx/sx/package.nix
+++ b/pkgs/by-name/sx/sx/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeDesktopItem,
   patsh,
+  coreutils,
   xorg,
   nixosTests,
 }:
@@ -24,12 +25,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ patsh ];
 
   buildInputs = [
+    coreutils # needed for cross
     xorg.xauth
     xorg.xorgserver
   ];
 
   postInstall = ''
-    patsh -f $out/bin/sx -s ${builtins.storeDir}
+    patsh -f $out/bin/sx -s ${builtins.storeDir} --path "$HOST_PATH"
 
     install -Dm755 -t $out/share/xsessions ${
       makeDesktopItem {
