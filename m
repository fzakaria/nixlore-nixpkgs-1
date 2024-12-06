From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Fri, 06 Dec 2024 13:42:00 +0000
Message-ID: <362412.patch.d8d8b8d9867b@nixpkgs.nixlore.dev>
In-Reply-To: <362412@nixpkgs.nixlore.dev>
References: <362412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362412/commits/d8d8b8d9867bef0235b531c2b991c5e5a83b9c51
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic-bin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index a7d7f127d5e4..f7fb2b7559c2 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -85,11 +85,17 @@ stdenv.mkDerivation {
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
 
