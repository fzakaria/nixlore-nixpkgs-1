From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: use system jemalloc
Date: Wed, 21 May 2025 14:07:41 +0000
Message-ID: <409430.patch.ceda4e89d31f@nixpkgs.nixlore.dev>
In-Reply-To: <409430@nixpkgs.nixlore.dev>
References: <409430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409430/commits/ceda4e89d31f3e3eded1af30b9b65858cab7b70b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the package on aarch64 16k-pagesize systems

(cherry picked from commit 29ae2000b1c073078267c0decf5e2755fdbdef94)
---
 pkgs/by-name/st/stalwart-mail/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 0a9ed8b7d733..16f984cb86c1 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -9,6 +9,7 @@
   sqlite,
   foundationdb,
   zstd,
+  rust-jemalloc-sys,
   stdenv,
   nix-update-script,
   nixosTests,
@@ -43,6 +44,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
     zstd
+    rust-jemalloc-sys
   ] ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
 
   # Issue: https://github.com/stalwartlabs/mail-server/issues/1104
