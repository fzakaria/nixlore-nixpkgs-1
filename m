From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/51] libuv: expose 'toDisable' from nix
Date: Wed, 08 Nov 2023 10:32:01 +0000
Message-ID: <266241.patch.cc0459249ef1@nixpkgs.nixlore.dev>
In-Reply-To: <266241@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241/commits/cc0459249ef1d2dfb6752251a945ad237e1502d1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to test libuv 1.47 but this broke one of the test.
Instead of copy/pasting the full list of tests to disable, this exposes
it so that one can write instead:

          libuv_147 = prev.libuv.overrideAttrs(oa: rec {
            version =  "1.47.0";
            src = prev.fetchFromGitHub {
              owner = "libuv";
              repo = "libuv";
              rev = "v${version}";
              sha256 = "sha256-J6qvq///A/tr+/vNRVCwCc80/VHKWQTYF6Mt1I+dBCU=";
            };
            doCheck = false;

            toDisable = oa.toDisable ++ [ "tcp_connect6_link_local" ];
          });
---
 pkgs/development/libraries/libuv/default.nix | 196 ++++++++++---------
 1 file changed, 99 insertions(+), 97 deletions(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 421d2d07e934..67155bdc5193 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.50.0";
   pname = "libuv";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "libuv";
     repo = "libuv";
@@ -39,105 +41,105 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  disabledTests =
+    [
+      "getnameinfo_basic"
+      "udp_send_hang_loop" # probably network-dependent
+      "tcp_connect_timeout" # tries to reach out to 8.8.8.8
+      "spawn_setuid_fails"
+      "spawn_setgid_fails"
+      "fs_chown" # user namespaces
+      "getaddrinfo_fail"
+      "getaddrinfo_fail_sync"
+      "tcp_connect6_link_local"
+      "threadpool_multiple_event_loops" # times out on slow machines
+      "get_passwd" # passed on NixOS but failed on other Linuxes
+      "tcp_writealot"
+      "udp_multicast_join"
+      "udp_multicast_join6"
+      "metrics_pool_events" # times out sometimes
+      "fs_fstat" # https://github.com/libuv/libuv/issues/2235#issuecomment-1012086927
+      # Assertion failed in test/test-tcp-bind6-error.c on line 60: r == UV_EADDRINUSE
+      # Assertion failed in test/test-tcp-bind-error.c on line 99: r == UV_EADDRINUSE
+      "tcp_bind6_error_addrinuse"
+      "tcp_bind_error_addrinuse_listen"
+      # https://github.com/libuv/libuv/pull/4075#issuecomment-1935572237
+      "thread_priority"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Sometimes: timeout (no output), failed uv_listen. Someone
+      # should report these failures to libuv team. There tests should
+      # be much more robust.
+      "process_title"
+      "emfile"
+      "poll_duplex"
+      "poll_unidirectional"
+      "ipc_listen_before_write"
+      "ipc_listen_after_write"
+      "ipc_tcp_connection"
+      "tcp_alloc_cb_fail"
+      "tcp_ping_pong"
+      "tcp_ref3"
+      "tcp_ref4"
+      "tcp_bind6_error_inval"
+      "tcp_read_stop"
+      "tcp_unexpected_read"
+      "tcp_write_to_half_open_connection"
+      "tcp_oob"
+      "tcp_close_accept"
+      "tcp_create_early_accept"
+      "tcp_create_early"
+      "tcp_close"
+      "tcp_bind_error_inval"
+      "tcp_bind_error_addrinuse"
+      "tcp_shutdown_after_write"
+      "tcp_open"
+      "tcp_write_queue_order"
+      "tcp_try_write"
+      "multiple_listen"
+      "delayed_accept"
+      "udp_recv_in_a_row"
+      "shutdown_close_tcp"
+      "shutdown_eof"
+      "shutdown_twice"
+      "callback_stack"
+      "tty_pty"
+      "condvar_5"
+      "hrtime"
+      # Tests that fail when sandboxing is enabled.
+      "fs_event_close_in_callback"
+      "fs_event_watch_dir"
+      "fs_event_error_reporting"
+      "fs_event_watch_dir_recursive"
+      "fs_event_watch_file"
+      "fs_event_watch_file_current_dir"
+      "fs_event_watch_file_exact_path"
+      "process_priority"
+      "udp_create_early_bad_bind"
+      "fs_event_watch_delete_dir"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "1.49.3") [
+      # https://github.com/libuv/libuv/issues/4650
+      # can enable on upgrade from 1.49.2
+      "udp_mmsg"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch32 [
+      # I observe this test failing with some regularity on ARMv7:
+      # https://github.com/libuv/libuv/issues/1871
+      "shutdown_close_pipe"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+      # EOPNOTSUPP when performed in jailed build env
+      "tcp_reuseport"
+      "udp_reuseport"
+      # Fails when built on non-nix FreeBSD
+      # https://github.com/libuv/libuv/issues/4606
+      "fs_event_watch_delete_dir"
+    ];
+
   postPatch =
     let
-      toDisable =
-        [
-          "getnameinfo_basic"
-          "udp_send_hang_loop" # probably network-dependent
-          "tcp_connect_timeout" # tries to reach out to 8.8.8.8
-          "spawn_setuid_fails"
-          "spawn_setgid_fails"
-          "fs_chown" # user namespaces
-          "getaddrinfo_fail"
-          "getaddrinfo_fail_sync"
-          "tcp_connect6_link_local"
-          "threadpool_multiple_event_loops" # times out on slow machines
-          "get_passwd" # passed on NixOS but failed on other Linuxes
-          "tcp_writealot"
-          "udp_multicast_join"
-          "udp_multicast_join6"
-          "metrics_pool_events" # times out sometimes
-          "fs_fstat" # https://github.com/libuv/libuv/issues/2235#issuecomment-1012086927
-
-          # Assertion failed in test/test-tcp-bind6-error.c on line 60: r == UV_EADDRINUSE
-          # Assertion failed in test/test-tcp-bind-error.c on line 99: r == UV_EADDRINUSE
-          "tcp_bind6_error_addrinuse"
-          "tcp_bind_error_addrinuse_listen"
-          # https://github.com/libuv/libuv/pull/4075#issuecomment-1935572237
-          "thread_priority"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # Sometimes: timeout (no output), failed uv_listen. Someone
-          # should report these failures to libuv team. There tests should
-          # be much more robust.
-          "process_title"
-          "emfile"
-          "poll_duplex"
-          "poll_unidirectional"
-          "ipc_listen_before_write"
-          "ipc_listen_after_write"
-          "ipc_tcp_connection"
-          "tcp_alloc_cb_fail"
-          "tcp_ping_pong"
-          "tcp_ref3"
-          "tcp_ref4"
-          "tcp_bind6_error_inval"
-          "tcp_read_stop"
-          "tcp_unexpected_read"
-          "tcp_write_to_half_open_connection"
-          "tcp_oob"
-          "tcp_close_accept"
-          "tcp_create_early_accept"
-          "tcp_create_early"
-          "tcp_close"
-          "tcp_bind_error_inval"
-          "tcp_bind_error_addrinuse"
-          "tcp_shutdown_after_write"
-          "tcp_open"
-          "tcp_write_queue_order"
-          "tcp_try_write"
-          "multiple_listen"
-          "delayed_accept"
-          "udp_recv_in_a_row"
-          "shutdown_close_tcp"
-          "shutdown_eof"
-          "shutdown_twice"
-          "callback_stack"
-          "tty_pty"
-          "condvar_5"
-          "hrtime"
-          # Tests that fail when sandboxing is enabled.
-          "fs_event_close_in_callback"
-          "fs_event_watch_dir"
-          "fs_event_error_reporting"
-          "fs_event_watch_dir_recursive"
-          "fs_event_watch_file"
-          "fs_event_watch_file_current_dir"
-          "fs_event_watch_file_exact_path"
-          "process_priority"
-          "udp_create_early_bad_bind"
-          "fs_event_watch_delete_dir"
-        ]
-        ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "1.49.3") [
-          # https://github.com/libuv/libuv/issues/4650
-          # can enable on upgrade from 1.49.2
-          "udp_mmsg"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isAarch32 [
-          # I observe this test failing with some regularity on ARMv7:
-          # https://github.com/libuv/libuv/issues/1871
-          "shutdown_close_pipe"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-          # EOPNOTSUPP when performed in jailed build env
-          "tcp_reuseport"
-          "udp_reuseport"
-          # Fails when built on non-nix FreeBSD
-          # https://github.com/libuv/libuv/issues/4606
-          "fs_event_watch_delete_dir"
-        ];
-      tdRegexp = lib.concatStringsSep "\\|" toDisable;
+      tdRegexp = lib.concatStringsSep "\\|" finalAttrs.disabledTests;
     in
     lib.optionalString (finalAttrs.finalPackage.doCheck) ''
       sed '/${tdRegexp}/d' -i test/test-list.h
