From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] link executable in $out/bin, add mainProgram back
Date: Fri, 20 Dec 2024 23:13:11 +0000
Message-ID: <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/65a9113bfea16138fa5dee763f77a4051d2da53f
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
index 170c2b2d28bb..60fbe9ef1727 100644
--- a/pkgs/by-name/th/thorium/package.nix
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -24,8 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications
+
+    mkdir -p "$out/Applications"
     cp -r ./Thorium.app $out/Applications
+
+    mkdir -p "$out/bin"
+    ln -sr "$out/Applications/Thorium.app/Contents/MacOS/Thorium" "$out/bin/thorium"
+
     runHook postInstall
   '';
 
@@ -33,9 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Chromium fork for Linux, Windows, MacOS, Android, and Raspberry Pi named after radioactive element No. 90.";
     homepage = "https://thorium.rocks/";
     license = lib.licenses.bsd3;
+    mainProgram = "thorium";
     maintainers = [ lib.maintainers.quinneden ];
     platforms = [ "aarch64-darwin" ]; # Upstream issue with building on x86_64-darwin, latest version only aarch64-darwin currently.
-
     # undmg has a problem reading the dmg file during the unpack phase on systems other than aarch64-darwin.
     # TODO: another way to unpack with this dependency?
     badPlatforms = [
