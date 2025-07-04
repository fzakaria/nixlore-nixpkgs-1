From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] rustPlatform.buildRustPackage: don't pass down useFetchCargoVendor
Date: Fri, 04 Jul 2025 14:09:35 +0000
Message-ID: <422427.patch.bca30d8653af@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/bca30d8653aff0d76104017cf360db65e3ca5868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can remove all usages in a treewide without having
mass rebuilds
---
 pkgs/build-support/rust/build-rust-package/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 91cffcb3fb5f..9a139a7e2c73 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -22,6 +22,7 @@ lib.extendMkDerivation {
     "depsExtraArgs"
     "cargoUpdateHook"
     "cargoLock"
+    "useFetchCargoVendor"
   ];
 
   extendDrvArgs =
