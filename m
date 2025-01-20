From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/release-small: add latestKernel test
Date: Mon, 20 Jan 2025 06:28:16 +0000
Message-ID: <375250.patch.6a580ab6705f@nixpkgs.nixlore.dev>
In-Reply-To: <375250@nixpkgs.nixlore.dev>
References: <375250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375250/commits/6a580ab6705f535dc83982f84eeb35413dec4f0b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
