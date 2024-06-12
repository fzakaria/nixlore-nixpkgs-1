From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rav1e: add version test
Date: Wed, 12 Jun 2024 00:33:16 +0000
Message-ID: <319175.patch.d12fe4763b21@nixpkgs.nixlore.dev>
In-Reply-To: <319175@nixpkgs.nixlore.dev>
References: <319175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319175/commits/d12fe4763b21681ea7e5ff3a6145cb0474bc145c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rav1e/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 2e63eb89d683..b90dd2d56a61 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -6,11 +6,13 @@
   fetchCrate,
   pkg-config,
   cargo-c,
+  darwin,
   libgit2,
+  libiconv,
   nasm,
+  testers,
   zlib,
-  libiconv,
-  darwin,
+  rav1e,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -55,6 +57,10 @@ rustPlatform.buildRustPackage rec {
     ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
+  passthru = {
+    tests.version = testers.testVersion { package = rav1e; };
+  };
+
   meta = {
     description = "Fastest and safest AV1 encoder";
     longDescription = ''
