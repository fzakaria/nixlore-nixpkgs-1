From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kime: fix build
Date: Tue, 04 Mar 2025 09:12:50 +0000
Message-ID: <386956.patch.26965ff374a3@nixpkgs.nixlore.dev>
In-Reply-To: <386956@nixpkgs.nixlore.dev>
References: <386956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386956/commits/26965ff374a3e49b66519d73a3ecb2768f5ae33b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failure on Rust 1.82 or later. See https://github.com/Riey/kime/issues/688

(cherry picked from commit 1a1e8ab785dca54655a5f10671eef1cc01970fb0)
---
 pkgs/by-name/ki/kime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index 2b8e2951571b..2561cfe9e076 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   RUST_BACKTRACE = 1;
+  # https://github.com/Riey/kime/issues/688
+  RUSTFLAGS = "-Clink-args=-L./target/release";
 
   meta = {
     homepage = "https://github.com/Riey/kime";
