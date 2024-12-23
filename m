From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenoh: disable all tests
Date: Mon, 23 Dec 2024 11:02:48 +0000
Message-ID: <367608.patch.a4def82fcf7b@nixpkgs.nixlore.dev>
In-Reply-To: <367608@nixpkgs.nixlore.dev>
References: <367608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367608/commits/a4def82fcf7b92cb842901838da865c731f013ba
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many tests rely on networking and fail in the build sandbox and on Hydra.
The list of tests individual tests has become too long.
---
 pkgs/by-name/ze/zenoh/package.nix | 52 +------------------------------
 1 file changed, 1 insertion(+), 51 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index be0fe0d26297..823025666682 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -31,57 +31,7 @@ rustPlatform.buildRustPackage rec {
     "zenoh-ext-examples"
   ];
 
-  checkFlags = [
-    # thread 'test_liveliness_query_clique' panicked at zenoh/tests/liveliness.rs:103:43:
-    # called `Result::unwrap()` on an `Err` value: Can not create a new TCP listener bound to tcp/localhost:47448...
-    "--skip test_liveliness_query_clique"
-    # thread 'test_liveliness_subscriber_double_client_history_middle' panicked at zenoh/tests/liveliness.rs:845:43:
-    # called `Result::unwrap()` on an `Err` value: Can not create a new TCP listener bound to tcp/localhost:47456...
-    "--skip test_liveliness_subscriber_double_client_history_middle"
-    # thread 'zenoh_matching_status_remote' panicked at zenoh/tests/matching.rs:155:5:
-    # assertion failed: received_status.ok().flatten().map(|s|
-    #             s.matching_subscribers()).eq(&Some(true))
-    "--skip zenoh_matching_status_remote"
-    # thread 'qos_pubsub' panicked at zenoh/tests/qos.rs:50:18:
-    # called `Result::unwrap()` on an `Err` value: Elapsed(())
-    "--skip qos_pubsub"
-    # never ending tests
-    "--skip router_linkstate"
-    "--skip three_node_combination"
-    "--skip three_node_combination_multicast"
-    # Error: Timeout at zenoh/tests/routing.rs:453.
-    "--skip gossip"
-    # thread 'zenoh_session_multicast' panicked at zenoh/tests/session.rs:85:49:
-    # called `Result::unwrap()` on an `Err` value: Can not create a new UDP link bound to udp/224.0.0.1:17448...
-    "--skip zenoh_session_multicast"
-    # thread 'tests::transport_multicast_compression_udp_only' panicked at io/zenoh-transport/tests/multicast_compression.rs:170:86:
-    # called `Result::unwrap()` on an `Err` value: Can not create a new UDP link bound to udp/224.24.220.245:21000...
-    "--skip tests::transport_multicast_compression_udp_only"
-    # thread 'tests::transport_multicast_udp_only' panicked at io/zenoh-transport/tests/multicast_transport.rs:167:86:
-    # called `Result::unwrap()` on an `Err` value: Can not create a new UDP link bound to udp/224.52.216.110:20000...
-    "--skip tests::transport_multicast_udp_only"
-    # thread 'openclose_tcp_only_connect_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:764:63:
-    # index out of bounds: the len is 0 but the index is 0
-    "--skip openclose_tcp_only_connect_with_interface_restriction"
-    # thread 'openclose_udp_only_listen_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:820:72:
-    # index out of bounds: the len is 0 but the index is 0
-    "--skip openclose_tcp_only_listen_with_interface_restriction"
-    # thread 'openclose_tcp_only_listen_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:783:72:
-    # index out of bounds: the len is 0 but the index is 0
-    "--skip openclose_udp_only_connect_with_interface_restriction"
-    # thread 'openclose_udp_only_connect_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:802:63:
-    # index out of bounds: the len is 0 but the index is 0
-    "--skip openclose_udp_only_listen_with_interface_restriction"
-
-    # These tests require a network interface and fail in the sandbox
-    "--skip openclose_quic_only_listen_with_interface_restriction"
-    "--skip openclose_quic_only_connect_with_interface_restriction"
-    "--skip openclose_tls_only_connect_with_interface_restriction"
-    "--skip openclose_tls_only_listen_with_interface_restriction"
-
-    # This test fails on Hydra
-    "--skip authenticator_quic"
-  ];
+  doCheck = false;
 
   passthru.tests.version = testers.testVersion {
     package = zenoh;
