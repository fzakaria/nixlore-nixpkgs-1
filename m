From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] julia_111-bin: 1.11.0 -> 1.11.1
Date: Tue, 08 Oct 2024 22:33:57 +0000
Message-ID: <347361.patch.1b5cd03b9229@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/1b5cd03b92296272e37dd169b6aaf3e5cb553f6f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix     | 10 +++++-----
 pkgs/development/compilers/julia/generic-bin.nix | 11 -----------
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 87fe963b2ea4..6b37255f3893 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -40,12 +40,12 @@ in
     { });
   julia_111-bin = wrapJulia (callPackage
     (import ./generic-bin.nix {
-      version = "1.11.0";
+      version = "1.11.1";
       sha256 = {
-        x86_64-linux = "bcf815553fda2ed7910524c8caa189c8e8191a40a799dd8b5fbed0d9dd6b882c";
-        aarch64-linux = "66b9195b4c6b85403834dca9ef4fcae75f15be906bb3bb2c48eccb780ab810a1";
-        x86_64-darwin = "e001d80b53cb9637402633f6cf50cbf2d83d4de03c4093783b8878265996e33d";
-        aarch64-darwin = "c25ae0c87a418555e40167e07524824659656cb60bac9d1e4a5d50d887abe560";
+        x86_64-linux = "cca8d13dc4507e4f62a129322293313ee574f300d4df9e7db30b7b41c5f8a8f3";
+        aarch64-linux = "bd623ef3801c5a56103464d349c7901d5cc034405ad289332c67f1e8ecc05840";
+        x86_64-darwin = "59885de9310788c1ed12f41e7d2c2f05eabd314888cd105d299837b76a4a7240";
+        aarch64-darwin = "e09d13e1c6c98452e91e698220688dd784ec8e5367e9e6443099c5f9aa2add78";
       };
     })
     { });
diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index aee994bc8edb..a7d7f127d5e4 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -88,17 +88,6 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  # Align libccalllazy* SONAMEs
-  # https://github.com/JuliaLang/julia/pull/55968
-  preFixup = lib.optionalString (version == "1.11.0" && stdenv.hostPlatform.isLinux) ''
-    patchelf "$out/lib/julia/libccalllazyfoo.so" \
-      --set-soname libccalllazyfoo.so \
-      --replace-needed ccalllazybar.so libccalllazybar.so
-    patchelf "$out/lib/julia/libccalllazybar.so" \
-      --set-soname libccalllazybar.so \
-      --replace-needed ccalllazyfoo.so libccalllazyfoo.so
-  '';
-
   # Breaks backtraces, etc.
   dontStrip = true;
 
