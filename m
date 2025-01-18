From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-make: add nix-update-script
Date: Sat, 18 Jan 2025 16:43:37 +0000
Message-ID: <374845.patch.782b9d48d208@nixpkgs.nixlore.dev>
In-Reply-To: <374845@nixpkgs.nixlore.dev>
References: <374845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374845/commits/782b9d48d208d68c9a50512980dd6c3df690ac3c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-make/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-make/package.nix b/pkgs/by-name/ca/cargo-make/package.nix
index 4c9f177700a4..cb4afb6cfecd 100644
--- a/pkgs/by-name/ca/cargo-make/package.nix
+++ b/pkgs/by-name/ca/cargo-make/package.nix
@@ -8,6 +8,7 @@
   openssl,
   stdenv,
   darwin,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,6 +48,8 @@ rustPlatform.buildRustPackage rec {
   #   https://travis-ci.org/sagiegurari/cargo-make
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Rust task runner and build tool";
     homepage = "https://github.com/sagiegurari/cargo-make";
