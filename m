From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] rocmPackages: remove unnecessary fixup phase when building rocm-runtime
Date: Sat, 10 Feb 2024 19:14:10 +0000
Message-ID: <287846.patch.5eac14880e4a@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/5eac14880e4a1f5bfd5b5cdd62faedc8785e7b20
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocm-runtime/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 927283eb4b02..8c3d0cdc976d 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -57,11 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '-mcode-object-version=4' '-mcode-object-version=5'
   '';
 
-  fixupPhase = ''
-    mkdir $out/hsa
-    ln -s $out/{include,lib} $out/hsa
-  '';
-
   passthru.updateScript = rocmUpdateScript {
     name = finalAttrs.pname;
     owner = finalAttrs.src.owner;
