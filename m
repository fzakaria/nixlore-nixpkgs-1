From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] swift: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:21 +0000
Message-ID: <370693.patch.e05898e31354@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/e05898e313547e4b7a0cc65add68b91dec565801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index b8a415900322..09a9e59eff3d 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -234,13 +234,11 @@ in stdenv.mkDerivation {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_swift
-      (darwinMinVersionHook deploymentVersion)
     ];
 
   # Will effectively be `buildInputs` when swift is put in `nativeBuildInputs`.
   depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [
     apple-sdk_swift
-    (darwinMinVersionHook deploymentVersion)
   ];
 
   # This is a partial reimplementation of our setup hook. Because we reuse
