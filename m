From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kime: fix build
Date: Tue, 04 Mar 2025 04:11:05 +0000
Message-ID: <386911.patch.1a1e8ab785dc@nixpkgs.nixlore.dev>
In-Reply-To: <386911@nixpkgs.nixlore.dev>
References: <386911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386911/commits/1a1e8ab785dca54655a5f10671eef1cc01970fb0
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failure on Rust 1.82 or later. See https://github.com/Riey/kime/issues/688
---
 pkgs/by-name/ki/kime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index b0debbb29f02..2fe8019f549f 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   RUST_BACKTRACE = 1;
+  # https://github.com/Riey/kime/issues/688
+  RUSTFLAGS = "-Clink-args=-L./target/release";
 
   meta = {
     homepage = "https://github.com/Riey/kime";
