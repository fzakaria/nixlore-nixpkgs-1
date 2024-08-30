From: "Johannes Arnold" <johannesarnold@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: Disable failing test
Date: Fri, 30 Aug 2024 06:13:39 +0000
Message-ID: <338330.patch.27849c0554e7@nixpkgs.nixlore.dev>
In-Reply-To: <338330@nixpkgs.nixlore.dev>
References: <338330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338330/commits/27849c0554e778841bddaac887a6969c253537fe
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 7f9aac48e725..4bce87528149 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
       "tcp_bind6_error_addrinuse" "tcp_bind_error_addrinuse_listen"
       # https://github.com/libuv/libuv/pull/4075#issuecomment-1935572237
       "thread_priority"
+      # Fails on exotic filesystems (https://github.com/NixOS/nixpkgs/issues/338114)
+      "fs_utime_round"
     ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Sometimes: timeout (no output), failed uv_listen. Someone
         # should report these failures to libuv team. There tests should
