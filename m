From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libuv: enable x64 darwin tests
Date: Tue, 10 Dec 2024 22:59:19 +0000
Message-ID: <364055.patch.2d91681b7f7a@nixpkgs.nixlore.dev>
In-Reply-To: <364055@nixpkgs.nixlore.dev>
References: <364055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364055/commits/2d91681b7f7a9e64eb075952a67ced112ff961ec
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x64 darwin now uses sdk 11 thus can enable tests requiring an sdk >
10.12
---
 pkgs/development/libraries/libuv/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index acee3efcef28..d8f914c60a49 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -127,12 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
           # can enable on upgrade from 1.49.2
           "udp_mmsg"
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-          # fail on macos < 10.15 (starting in libuv 1.47.0)
-          "fs_write_alotof_bufs_with_offset"
-          "fs_write_multiple_bufs"
-          "fs_read_bufs"
-        ]
         ++ lib.optionals stdenv.hostPlatform.isAarch32 [
           # I observe this test failing with some regularity on ARMv7:
           # https://github.com/libuv/libuv/issues/1871
