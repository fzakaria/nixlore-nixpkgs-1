From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] icoutils: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:51 +0000
Message-ID: <371310.patch.e28dd23eed8b@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/e28dd23eed8b0265b3bae12369cabf6e3e498914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icoutils/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ic/icoutils/package.nix b/pkgs/by-name/ic/icoutils/package.nix
index 399ff1cc6234..e85ef53206a8 100644
--- a/pkgs/by-name/ic/icoutils/package.nix
+++ b/pkgs/by-name/ic/icoutils/package.nix
@@ -37,9 +37,6 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [ perlPackages.LWP ];
 
-  # Fixes build failures on Darwin. These should be defined in `TargetConditional.h`, but it’s failing anyway.
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DTARGET_OS_IPHONE=0 -DTARGET_OS_EMBEDDED=0";
-
   postPatch = ''
     patchShebangs extresso/extresso
     patchShebangs extresso/extresso.in
