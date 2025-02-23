From: "AmazinAxel" <axel@amazinaxel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Better fix
Date: Sun, 23 Feb 2025 01:10:22 +0000
Message-ID: <384389.patch.d7d157aa7f84@nixpkgs.nixlore.dev>
In-Reply-To: <384389@nixpkgs.nixlore.dev>
References: <384389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384389/commits/d7d157aa7f84c6d3a972074a67d493d2f491c140
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index bae18ae650b9..ddb3c8eb6ad4 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -43,9 +43,6 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = ./update.sh;
 
-  # Workaround: otherwise the build fails with broken symlinks
-  dontCheckForBrokenSymlinks = true;
-
   nativeBuildInputs = [
     wrapGAppsHook3
     autoPatchelfHook
@@ -115,6 +112,7 @@ stdenv.mkDerivation rec {
     rpmextract $src
     mv $out/usr/* $out
     rm -r $out/usr
+    rm -r $out/lib/.build-id
 
     runHook postInstall
   '';
