From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] tailscale: fix darwin build
Date: Mon, 17 Mar 2025 20:55:26 +0000
Message-ID: <390765.patch.37ed8c671f5b@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/37ed8c671f5b428f0b7f4d6ca7e73dc943a3487d
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #387340
---
 pkgs/by-name/ta/tailscale/package.nix | 89 +++++++++++++++++----------
 1 file changed, 55 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 7a388ee19e9a..bf36b06e180a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -12,11 +12,12 @@
   getent,
   iproute2,
   iptables,
-  lsof,
   shadow,
   procps,
   # runtime tooling - darwin
   lsof,
+  # check phase tooling - darwin
+  unixtools,
 
   nixosTests,
   tailscale-nginx-auth,
@@ -57,6 +58,10 @@ buildGoModule {
     installShellFiles
   ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    unixtools.netstat
+  ];
+
   CGO_ENABLED = 0;
 
   subPackages = [
@@ -87,6 +92,10 @@ buildGoModule {
     rm -rf ./tool
   '';
 
+  # Tests start http servers which need to bind to local addresses:
+  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # feed in all tests for testing
     # subPackages above limits what is built to just what we
@@ -99,39 +108,51 @@ buildGoModule {
 
   checkFlags =
     let
-      skippedTests = [
-        # dislikes vendoring
-        "TestPackageDocs" # .
-        # tries to start tailscaled
-        "TestContainerBoot" # cmd/containerboot
-
-        # just part of a tool which generates yaml for k8s CRDs
-        # requires helm
-        "Test_generate" # cmd/k8s-operator/generate
-        # self reported potentially flakey test
-        "TestConnMemoryOverhead" # control/controlbase
-
-        # interacts with `/proc/net/route` and need a default route
-        "TestDefaultRouteInterface" # net/netmon
-        "TestRouteLinuxNetlink" # net/netmon
-        "TestGetRouteTable" # net/routetable
-
-        # remote udp call to 8.8.8.8
-        "TestDefaultInterfacePortable" # net/netutil
-
-        # launches an ssh server which works when provided openssh
-        # also requires executing commands but nixbld user has /noshell
-        "TestSSH" # ssh/tailssh
-        # wants users alice & ubuntu
-        "TestMultipleRecorders" # ssh/tailssh
-        "TestSSHAuthFlow" # ssh/tailssh
-        "TestSSHRecordingCancelsSessionsOnUploadFailure" # ssh/tailssh
-        "TestSSHRecordingNonInteractive" # ssh/tailssh
-
-        # test for a dev util which helps to fork golang.org/x/crypto/acme
-        # not necessary and fails to match
-        "TestSyncedToUpstream" # tempfork/acme
-      ];
+      skippedTests =
+        [
+          # dislikes vendoring
+          "TestPackageDocs" # .
+          # tries to start tailscaled
+          "TestContainerBoot" # cmd/containerboot
+
+          # just part of a tool which generates yaml for k8s CRDs
+          # requires helm
+          "Test_generate" # cmd/k8s-operator/generate
+          # self reported potentially flakey test
+          "TestConnMemoryOverhead" # control/controlbase
+
+          # interacts with `/proc/net/route` and need a default route
+          "TestDefaultRouteInterface" # net/netmon
+          "TestRouteLinuxNetlink" # net/netmon
+          "TestGetRouteTable" # net/routetable
+
+          # remote udp call to 8.8.8.8
+          "TestDefaultInterfacePortable" # net/netutil
+
+          # launches an ssh server which works when provided openssh
+          # also requires executing commands but nixbld user has /noshell
+          "TestSSH" # ssh/tailssh
+          # wants users alice & ubuntu
+          "TestMultipleRecorders" # ssh/tailssh
+          "TestSSHAuthFlow" # ssh/tailssh
+          "TestSSHRecordingCancelsSessionsOnUploadFailure" # ssh/tailssh
+          "TestSSHRecordingNonInteractive" # ssh/tailssh
+
+          # test for a dev util which helps to fork golang.org/x/crypto/acme
+          # not necessary and fails to match
+          "TestSyncedToUpstream" # tempfork/acme
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # syscall default route interface en0 differs from netstat
+          "TestLikelyHomeRouterIPSyscallExec" # net/netmon
+
+          # Even with __darwinAllowLocalNetworking this doesn't work.
+          # panic: write udp [::]:59507->127.0.0.1:50830: sendto: operation not permitted
+          "TestUDP" # net/socks5
+
+          # portlist_test.go:81: didn't find ephemeral port in p2 53643
+          "TestPoller" # portlist
+        ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
