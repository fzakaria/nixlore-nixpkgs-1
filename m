From: "michaelBelsanti" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-ge-bin: remove uneeded changes
Date: Mon, 10 Feb 2025 10:20:23 +0000
Message-ID: <380860.patch.91b988a499d9@nixpkgs.nixlore.dev>
In-Reply-To: <380860@nixpkgs.nixlore.dev>
References: <380860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380860/commits/91b988a499d9c456ca333ca3aa44953ce2074fa7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78ffd8bb3795c7f336ac599bd89bc1efbdace5a5)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 0108c96130d0..0f3b4d69afea 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -34,8 +34,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir $steamcompattool
     ln -s $src/* $steamcompattool
-    rm $steamcompattool/{compatibilitytool.vdf,proton,version}
-    cp $src/{compatibilitytool.vdf,proton,version} $steamcompattool
+    rm $steamcompattool/compatibilitytool.vdf
+    cp $src/compatibilitytool.vdf $steamcompattool
 
     runHook postInstall
   '';
@@ -43,8 +43,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   preFixup = ''
     substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
       --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
-    substituteInPlace "$steamcompattool/proton" \
-      --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
   '';
 
   /*
