From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] cargo-clone: fix build on Darwin
Date: Thu, 28 Nov 2024 06:01:42 +0000
Message-ID: <359737.patch.37909fd49a72@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/37909fd49a72891d00b5005aa2d0e725baaa8832
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-clone/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index 1aad2fdf19b9..f1d0819e5ac8 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -8,6 +8,7 @@
   CoreServices,
   Security,
   SystemConfiguration,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage rec {
       CoreServices
       Security
       SystemConfiguration
+      zlib
     ];
 
   # requires internet access
