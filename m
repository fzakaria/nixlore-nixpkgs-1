From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wstunnel: run the VM test on Linux only
Date: Wed, 02 Oct 2024 21:08:36 +0000
Message-ID: <346011.patch.bf8c66fc22a5@nixpkgs.nixlore.dev>
In-Reply-To: <346011@nixpkgs.nixlore.dev>
References: <346011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346011/commits/bf8c66fc22a5de0d5982922175d234e5edf379d2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wstunnel.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/wstunnel.nix b/nixos/tests/wstunnel.nix
index 7a0a8ce3496a..753f78061e7b 100644
--- a/nixos/tests/wstunnel.nix
+++ b/nixos/tests/wstunnel.nix
@@ -1,3 +1,5 @@
+{ lib, ... }:
+
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   domain = certs.domain;
@@ -6,6 +8,8 @@ in
 {
   name = "wstunnel";
 
+  meta.platforms = lib.platforms.linux;
+
   nodes = {
     server = {
       virtualisation.vlans = [ 1 ];
