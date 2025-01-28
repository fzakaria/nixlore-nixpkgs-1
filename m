From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] nixos/release-small: add latestKernel test
Date: Tue, 28 Jan 2025 17:05:01 +0000
Message-ID: <377592.patch.9ccfdd3b3298@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/9ccfdd3b3298b3cd4ebd41ff20f3e50be831b2af
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a580ab6705f535dc83982f84eeb35413dec4f0b)
---
 nixos/release-small.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index d2dc59b8ebab..27857b0cdfd2 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -64,6 +64,11 @@ rec {
         proxy
         simple
         ;
+      latestKernel = {
+        inherit (nixos'.tests.latestKernel)
+          login
+          ;
+      };
       installer = {
         inherit (nixos'.tests.installer)
           lvm
@@ -137,6 +142,7 @@ rec {
           "nixos.tests.ipv6"
           "nixos.tests.installer.simpleUefiSystemdBoot"
           "nixos.tests.login"
+          "nixos.tests.latestKernel.login"
           "nixos.tests.misc"
           "nixos.tests.nat.firewall"
           "nixos.tests.nat.standalone"
