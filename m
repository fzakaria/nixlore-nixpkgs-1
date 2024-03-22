From: "Andre A. Gomes" <andremegafone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 13:04:05 +0000
Message-ID: <298034.patch.033d4620d46f@nixpkgs.nixlore.dev>
In-Reply-To: <298034@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034/commits/033d4620d46f386704daa8cee01af3f7ba5bc051
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 2371ed651950..bbfc8e079a4e 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -173,6 +173,7 @@ stdenv.mkDerivation (self: rec {
 
   buildArgs = [
     "--prefix=$out"
+    "--dynamic-space-size=3072"
     "--xc-host=${lib.escapeShellArg bootstrapLisp'}"
   ] ++ builtins.map (x: "--with-${x}") self.enableFeatures
   ++ builtins.map (x: "--without-${x}") self.disableFeatures
