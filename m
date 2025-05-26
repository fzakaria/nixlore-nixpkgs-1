From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "stalwart-mail: use system jemalloc" (#411201)
Date: Mon, 26 May 2025 20:04:04 +0000
Message-ID: <411226.patch.3f3d944b9b4b@nixpkgs.nixlore.dev>
In-Reply-To: <411226@nixpkgs.nixlore.dev>
References: <411226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411226/commits/3f3d944b9b4b49ffa751a7f81851f89b3d8b10c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2833acefc33729fa390610ed75dc0e9a85995c6)
---
 pkgs/by-name/st/stalwart-mail/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 16f984cb86c1..0a9ed8b7d733 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -9,7 +9,6 @@
   sqlite,
   foundationdb,
   zstd,
-  rust-jemalloc-sys,
   stdenv,
   nix-update-script,
   nixosTests,
@@ -44,7 +43,6 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
     zstd
-    rust-jemalloc-sys
   ] ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
 
   # Issue: https://github.com/stalwartlabs/mail-server/issues/1104
