From: "0xb10c" <b10c@b10c.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitcoin: enable WITH_USDT to match GUIX builds
Date: Tue, 15 Apr 2025 16:43:24 +0000
Message-ID: <398911.patch.4294f4cf3ee4@nixpkgs.nixlore.dev>
In-Reply-To: <398911@nixpkgs.nixlore.dev>
References: <398911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398911/commits/4294f4cf3ee4e4c822ddda37eefddf6e5a3e6a8c
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Bitcoin Core upstream GUIX release builds enable WITH_USDT.
To match these, enable this here too.
---
 pkgs/applications/blockchains/bitcoin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 50bbea4721f7..09d0be9bc458 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -14,6 +14,7 @@
   db48,
   sqlite,
   qrencode,
+  libsystemtap,
   qtbase ? null,
   qttools ? null,
   python3,
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
       zeromq
       zlib
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libsystemtap ]
     ++ lib.optionals withWallet [ sqlite ]
     # building with db48 (for legacy descriptor wallet support) is broken on Darwin
     ++ lib.optionals (withWallet && !stdenv.hostPlatform.isDarwin) [ db48 ]
@@ -96,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "WITH_ZMQ" true)
       # building with db48 (for legacy wallet support) is broken on Darwin
       (lib.cmakeBool "WITH_BDB" (withWallet && !stdenv.hostPlatform.isDarwin))
+      (lib.cmakeBool "WITH_USDT" (stdenv.hostPlatform.isLinux))
     ]
     ++ lib.optionals (!finalAttrs.doCheck) [
       (lib.cmakeBool "BUILD_TESTS" false)
