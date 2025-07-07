From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.buildRustPackage: don't pass down useFetchCargoVendor
Date: Mon, 07 Jul 2025 14:40:47 +0000
Message-ID: <423228.patch.4a828092fefa@nixpkgs.nixlore.dev>
In-Reply-To: <423228@nixpkgs.nixlore.dev>
References: <423228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423228/commits/4a828092fefad4c4dfeea5d41c139957b0a57c18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can remove all usages in a treewide without having
mass rebuilds

(cherry picked from commit bca30d8653aff0d76104017cf360db65e3ca5868)
---
 pkgs/build-support/rust/build-rust-package/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 2d215a4eb010..a46b37c2807f 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -23,6 +23,7 @@ lib.extendMkDerivation {
     "depsExtraArgs"
     "cargoUpdateHook"
     "cargoLock"
+    "useFetchCargoVendor"
   ];
 
   extendDrvArgs =
