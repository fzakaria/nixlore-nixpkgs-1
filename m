From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libuv: disable flaky darwin test
Date: Tue, 10 Dec 2024 22:59:18 +0000
Message-ID: <364055.patch.1347cc78b4d0@nixpkgs.nixlore.dev>
In-Reply-To: <364055@nixpkgs.nixlore.dev>
References: <364055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364055/commits/1347cc78b4d0ac0f4a2dad15faf57191f3f77601
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test fails on darwin sometimes
---
 pkgs/development/libraries/libuv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index a639f037641e..acee3efcef28 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -122,6 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
           "udp_create_early_bad_bind"
           "fs_event_watch_delete_dir"
         ]
+        ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "1.49.3") [
+          # https://github.com/libuv/libuv/issues/4650
+          # can enable on upgrade from 1.49.2
+          "udp_mmsg"
+        ]
         ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
           # fail on macos < 10.15 (starting in libuv 1.47.0)
           "fs_write_alotof_bufs_with_offset"
