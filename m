From: "Jan Likar" <jan.likar@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clone: 1.2.1 -> 1.2.3
Date: Sat, 24 Aug 2024 17:47:11 +0000
Message-ID: <337058.patch.391c7f628576@nixpkgs.nixlore.dev>
In-Reply-To: <337058@nixpkgs.nixlore.dev>
References: <337058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337058/commits/391c7f628576451dfe958cc01410303ec53d38e2
X-GitHub-Login: JanLikar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a breaking change in Rust compiler 1.80.0 cargo-clone cannot be built.
See NixOS/nixpkgs#332957.

Version 1.2.3 includes a fix for this issue and several cargo-clone dependency updates.
Changelog: https://github.com/JanLikar/cargo-clone/blob/v1.2.3/CHANGELOG.md
---
 pkgs/development/tools/rust/cargo-clone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index 6a8f432ecab7..e4e9b0792852 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-clone";
-  version = "1.2.1";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "janlikar";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-al+C3p9jzPbykflt3WN+SibHm/AN4BdTxuTGmFiGGrE=";
+    sha256 = "sha256-kK0J1Vfx1T17CgZ3DV9kQbAUxk4lEfje5p6QvdBS5VQ=";
   };
 
-  cargoHash = "sha256-sQVjK6i+wXwOfQMvnatl6PQ1S+91I58YEtRjzjSNNo8=";
+  cargoHash = "sha256-6UUaOwu6N/XFdGEnoAX5zM4xTsqwHwPrmZ1t5huF6nM=";
 
   nativeBuildInputs = [ pkg-config ];
 
