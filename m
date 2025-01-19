From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodegen: bundle included settings presets
Date: Sun, 19 Jan 2025 00:58:24 +0000
Message-ID: <374925.patch.9aa898f52af4@nixpkgs.nixlore.dev>
In-Reply-To: <374925@nixpkgs.nixlore.dev>
References: <374925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374925/commits/9aa898f52af4571a4cffad1d4ba704e9f58d637c
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcodegen/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcodegen/package.nix b/pkgs/by-name/xc/xcodegen/package.nix
index d302092be93c..b898315b471a 100644
--- a/pkgs/by-name/xc/xcodegen/package.nix
+++ b/pkgs/by-name/xc/xcodegen/package.nix
@@ -50,8 +50,9 @@ swiftPackages.stdenv.mkDerivation (finalAttrs: {
     '';
 
   installPhase = ''
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/share/xcodegen
     cp "$(swiftpmBinPath)/${finalAttrs.pname}" $out/bin/
+    cp -r SettingPresets $out/share/xcodegen/SettingPresets
   '';
 
   nativeInstallCheckInputs = [
