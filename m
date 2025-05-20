From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: use system jemalloc
Date: Tue, 20 May 2025 10:40:21 +0000
Message-ID: <409024.patch.29ae2000b1c0@nixpkgs.nixlore.dev>
In-Reply-To: <409024@nixpkgs.nixlore.dev>
References: <409024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409024/commits/29ae2000b1c073078267c0decf5e2755fdbdef94
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the package on aarch64 16k-pagesize systems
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
