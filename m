From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Thu, 06 Mar 2025 22:15:23 +0000
Message-ID: <387743.patch.dba30f04e056@nixpkgs.nixlore.dev>
In-Reply-To: <387743@nixpkgs.nixlore.dev>
References: <387743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387743/commits/dba30f04e056720749356dc3136869ea61d64517
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8d8b8d9867bef0235b531c2b991c5e5a83b9c51)
---
 pkgs/development/compilers/julia/generic-bin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 387cb949b817..19dd06778b54 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -94,11 +94,17 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
     cp -r . $out
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # "$out/share" is intentionally omitted since it contains
+    # julia package images and patchelf would break them
+    autoPatchelf "$out/bin" "$out/lib" "$out/libexec"
+  '' + ''
     runHook postInstall
   '';
 
   # Breaks backtraces, etc.
   dontStrip = true;
+  dontAutoPatchelf = true;
 
   doInstallCheck = true;
 
