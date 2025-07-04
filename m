From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: enable darwin tests
Date: Fri, 04 Jul 2025 19:02:29 +0000
Message-ID: <422487.patch.e34f36968e9b@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487/commits/e34f36968e9bdc5b1a87bf6d2be7c2b7e3966e18
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflared/package.nix | 102 ++++++++++++++----------
 1 file changed, 58 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 9dd0007a36ac..d4986e4d8872 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -27,50 +27,64 @@ buildGoModule rec {
     "-X github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager=nixpkgs"
   ];
 
-  preCheck = ''
-    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
-    export HOME="$(mktemp -d)"
-
-    # Workaround for: protocol_test.go:11:
-    #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
-    substituteInPlace "edgediscovery/protocol_test.go" \
-      --replace "TestProtocolPercentage" "SkipProtocolPercentage"
-
-    # Workaround for: origin_icmp_proxy_test.go:46:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestICMPRouterEcho" "SkipICMPRouterEcho"
-
-    # Workaround for: origin_icmp_proxy_test.go:110:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestConcurrentRequestsToSameDst" "SkipConcurrentRequestsToSameDst"
-
-    # Workaround for: origin_icmp_proxy_test.go:242:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestICMPRouterRejectNotEcho" "SkipICMPRouterRejectNotEcho"
-
-    # Workaround for: origin_icmp_proxy_test.go:108:
-    #   Received unexpected error: cannot create ICMPv4 proxy: Group ID 100 is not between ping group 65534 to 65534 nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestTraceICMPRouterEcho" "SkipTraceICMPRouterEcho"
-
-    # Workaround for: icmp_posix_test.go:28: socket: permission denied
-    substituteInPlace "ingress/icmp_posix_test.go" \
-      --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
-
-    # Workaround for: icmp_posix_test.go:88: Received unexpected error: Group ID 100 is not between ping group 65534 to 65534
-    substituteInPlace "ingress/icmp_posix_test.go" \
-      --replace "TestReuseFunnel" "SkipReuseFunnel"
-
-    # Workaround for: manager_test.go:197:
-    #   Should be false
-    substituteInPlace "datagramsession/manager_test.go" \
-      --replace "TestManagerCtxDoneCloseSessions" "SkipManagerCtxDoneCloseSessions"
-  '';
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  preCheck =
+    ''
+      # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
+      export HOME="$(mktemp -d)"
+
+      # Workaround for: protocol_test.go:11:
+      #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
+      substituteInPlace "edgediscovery/protocol_test.go" \
+        --replace "TestProtocolPercentage" "SkipProtocolPercentage"
+
+      # Workaround for: origin_icmp_proxy_test.go:46:
+      #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+      substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+        --replace "TestICMPRouterEcho" "SkipICMPRouterEcho"
+
+      # Workaround for: origin_icmp_proxy_test.go:110:
+      #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+      substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+        --replace "TestConcurrentRequestsToSameDst" "SkipConcurrentRequestsToSameDst"
+
+      # Workaround for: origin_icmp_proxy_test.go:242:
+      #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+      substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+        --replace "TestICMPRouterRejectNotEcho" "SkipICMPRouterRejectNotEcho"
+
+      # Workaround for: origin_icmp_proxy_test.go:108:
+      #   Received unexpected error: cannot create ICMPv4 proxy: Group ID 100 is not between ping group 65534 to 65534 nor ICMPv6 proxy: socket: permission denied
+      substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+        --replace "TestTraceICMPRouterEcho" "SkipTraceICMPRouterEcho"
+
+      # Workaround for: icmp_posix_test.go:28: socket: permission denied
+      substituteInPlace "ingress/icmp_posix_test.go" \
+        --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
+
+      # Workaround for: icmp_posix_test.go:88: Received unexpected error: Group ID 100 is not between ping group 65534 to 65534
+      substituteInPlace "ingress/icmp_posix_test.go" \
+        --replace "TestReuseFunnel" "SkipReuseFunnel"
+
+      # Workaround for: manager_test.go:197:
+      #   Should be false
+      substituteInPlace "datagramsession/manager_test.go" \
+        --replace "TestManagerCtxDoneCloseSessions" "SkipManagerCtxDoneCloseSessions"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Workaround for panic: test timed out after 10m0s
+      substituteInPlace "quic/safe_stream_test.go" \
+        --replace-fail "TestSafeStreamClose" "SkipSafeStreamClose"
+
+      # Workaround for: []connection.Event(nil) does not contain connection.Event{Index:0x0, EventType:5, Location:"", Protocol:0, URL:"", EdgeAddress:net.IP(nil)}
+      substituteInPlace "connection/http2_test.go" \
+        --replace-fail "TestGracefulShutdownHTTP2" "SkipGracefulShutdownHTTP2"
+
+      # Workaround for: Fail in goroutine after TestReadServerEvent_InvalidWebSocketMessageType has completed
+      substituteInPlace "management/events_test.go" \
+        --replace-fail "TestReadServerEvent" "SkipReadServerEvent"
+    '';
+
+  __darwinAllowLocalNetworking = true;
 
   passthru = {
     tests.simple = callPackage ./tests.nix { inherit version; };
