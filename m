From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildRustPackage: remove ineffective extendDrvArgs element
Date: Sat, 22 Feb 2025 21:08:21 +0000
Message-ID: <384345.patch.d84d1eeb22a1@nixpkgs.nixlore.dev>
In-Reply-To: <384345@nixpkgs.nixlore.dev>
References: <384345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384345/commits/d84d1eeb22a19def830ffa180fc2d004c3c69eb1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoDeps gets shadowed in the implementation
whether or not it is excluded.
---
 pkgs/build-support/rust/build-rust-package/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index a3f0845eae5e..421b69fb3488 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -23,7 +23,6 @@ lib.extendMkDerivation {
   excludeDrvArgNames = [
     "depsExtraArgs"
     "cargoUpdateHook"
-    "cargoDeps"
     "cargoLock"
   ];
 
