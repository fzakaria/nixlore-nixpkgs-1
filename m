From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] rocmPackages: stop adding symlinks to hipify output
Date: Sat, 10 Feb 2024 19:14:08 +0000
Message-ID: <287846.patch.f3b4f4a99019@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/f3b4f4a99019c716360e9d19bd0a46569ba3665f
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/hipify/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hipify/default.nix b/pkgs/development/rocm-modules/6/hipify/default.nix
index b76016124f1d..29109a701856 100644
--- a/pkgs/development/rocm-modules/6/hipify/default.nix
+++ b/pkgs/development/rocm-modules/6/hipify/default.nix
@@ -32,10 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = finalAttrs.src.repo;
   };
 
-  # Fixup bad symlinks
   postInstall = ''
-    mkdir $out/hip
-    ln -s $out/bin $out/hip/bin
     patchShebangs $out/bin
   '';
 
