From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 00:32:11 +0000
Message-ID: <388091.patch.3336ee20a187@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091/commits/3336ee20a187ba17bd83981fb2c49ad223503eac
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnutls/package.nix     | 4 ++++
 pkgs/by-name/le/leancrypto/package.nix | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index c132697abbd7..db8b57e8b01d 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -23,6 +23,8 @@
   libunistring,
   withP11-kit ? !stdenv.hostPlatform.isStatic,
   p11-kit,
+  withLeancrypto ? true,
+  leancrypto,
   # certificate compression - only zlib now, more possible: zstd, brotli
 
   # for passthru.tests
@@ -123,6 +125,7 @@ stdenv.mkDerivation rec {
       "--enable-fast-install"
       "--with-unbound-root-key-file=${dns-root-data}/root.key"
       (lib.withFeature withP11-kit "p11-kit")
+      (lib.withFeature withLeancrypto "leancrypto")
       (lib.enableFeature cxxBindings "cxx")
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -158,6 +161,7 @@ stdenv.mkDerivation rec {
     libiconv
   ]
   ++ lib.optional withP11-kit p11-kit
+  ++ lib.optional withLeancrypto leancrypto
   ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 570829a6feda..035184be4a93 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
         publicDomain
         cc0
       ]
-      ++ lib.optional withCertGenerators [
+      ++ lib.optionals withCertGenerators [
         gpl2Only
         unfree
       ];
