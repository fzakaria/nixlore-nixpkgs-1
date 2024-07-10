From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coredns: add nixosTests.kubernetes dns tests to passthru.tests
Date: Wed, 10 Jul 2024 19:07:30 +0000
Message-ID: <326165.patch.c23dba8fcf32@nixpkgs.nixlore.dev>
In-Reply-To: <326165@nixpkgs.nixlore.dev>
References: <326165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326165/commits/c23dba8fcf323852be9b733b2a7cf3b9c04b9c57
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these tests appear to use coredns

(cherry picked from commit ceeb0dc940d12944721e6d3ffe7cc214be100f41)
---
 pkgs/servers/dns/coredns/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index fc99dd9078e1..e7e4136fe3af 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -3,6 +3,7 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, nixosTests
 , externalPlugins ? []
 , vendorHash ? "sha256-mp+0/DQTNsgAZTnLqcQq1HVLAfKr5vUGYSZlIvM7KpE="
 }:
@@ -74,6 +75,11 @@ in buildGoModule rec {
     installManPage man/*
   '';
 
+  passthru.tests = {
+    kubernetes-single-node = nixosTests.kubernetes.dns-single-node;
+    kubernetes-multi-node = nixosTests.kubernetes.dns-multi-node;
+  };
+
   meta = with lib; {
     homepage = "https://coredns.io";
     description = "A DNS server that runs middleware";
