From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunpaper: 2.0 -> 2.1
Date: Fri, 09 Aug 2024 23:12:27 +0000
Message-ID: <333553.patch.88396a022b91@nixpkgs.nixlore.dev>
In-Reply-To: <333553@nixpkgs.nixlore.dev>
References: <333553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333553/commits/88396a022b91ff694df311361a6dd480d457059c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eclairevoyant <contactmeongithubinstead@proton.me>
---
 pkgs/by-name/su/sunpaper/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/sunpaper/package.nix b/pkgs/by-name/su/sunpaper/package.nix
index e704cb87f1c6..8aa569922bf9 100644
--- a/pkgs/by-name/su/sunpaper/package.nix
+++ b/pkgs/by-name/su/sunpaper/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sunpaper";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "hexive";
     repo = "sunpaper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8s7SS79wCS0nRR7IpkshP5QWJqqKEeBu6EtFPDM+2cM=";
+    hash = "sha256-koCK0ntzRf8OXoUj5DJdPWsFDD8EAMjnGdM1B5oeBBc=";
   };
 
   buildInputs = [
@@ -23,9 +23,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace sunpaper.sh \
-      --replace "sunwait" "${lib.getExe sunwait}" \
-      --replace "setwallpaper" "${lib.getExe' wallutils "setwallpaper"}" \
-      --replace '$HOME/sunpaper/images/' "$out/share/sunpaper/images/"
+      --replace-fail "sunwait" "${lib.getExe sunwait}" \
+      --replace-fail "setwallpaper" "${lib.getExe' wallutils "setwallpaper"}" \
+      --replace-fail '$HOME/sunpaper/images/' "$out/share/sunpaper/images/" \
+      --replace-fail '/usr/share' '/etc'
   '';
 
   installPhase = ''
