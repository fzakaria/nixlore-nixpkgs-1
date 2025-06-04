From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viddy: remove RUSTC_BOOTSTRAP
Date: Wed, 04 Jun 2025 06:29:48 +0000
Message-ID: <413813.patch.b04c2b5800b0@nixpkgs.nixlore.dev>
In-Reply-To: <413813@nixpkgs.nixlore.dev>
References: <413813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413813/commits/b04c2b5800b028b5cfb100e7d80a3d775b526815
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream prefer stable rust-toolchain since v1.0.0-rc.6

ref: https://github.com/sachaos/viddy/commit/f0e835843e50fda81b79fc4558ebee2d8003e481
---
 pkgs/by-name/vi/viddy/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
index de37893373a3..2678cdb37212 100644
--- a/pkgs/by-name/vi/viddy/package.nix
+++ b/pkgs/by-name/vi/viddy/package.nix
@@ -18,9 +18,6 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-Bp3t/fjaFeouIoKlRvQPVDlc46Ggitfx6HUXE+RZN0A=";
 
-  # requires nightly features
-  env.RUSTC_BOOTSTRAP = 1;
-
   env.VERGEN_BUILD_DATE = "2024-11-28"; # managed via the update script
   env.VERGEN_GIT_DESCRIBE = "Nixpkgs";
 
