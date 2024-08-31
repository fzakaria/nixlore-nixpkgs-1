From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/wireguard: tie kernel version to test to default
Date: Sat, 31 Aug 2024 14:09:56 +0000
Message-ID: <338632.patch.891a1f78e8c9@nixpkgs.nixlore.dev>
In-Reply-To: <338632@nixpkgs.nixlore.dev>
References: <338632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338632/commits/891a1f78e8c9481fb3ad3205fcae2ad925289bd4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When wireguard began being tested on multiple kernel versions, the
current default version at the time was hard coded:
41bd6d2614749d12ce5ded3e991555b56ea6b2dc.

We should update this and prevent it from becoming stale ever again by
computing the default value.
---
 nixos/tests/wireguard/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
index c30f1b74770b..fc22f06b778b 100644
--- a/nixos/tests/wireguard/default.nix
+++ b/nixos/tests/wireguard/default.nix
@@ -1,7 +1,8 @@
 { system ? builtins.currentSystem
 , config ? { }
 , pkgs ? import ../../.. { inherit system config; }
-, kernelVersionsToTest ? [ "5.4" "latest" ]
+  # Test current default (LTS) and latest kernel
+, kernelVersionsToTest ? [ (pkgs.lib.versions.majorMinor pkgs.linuxPackages.kernel.version) "latest" ]
 }:
 
 with pkgs.lib;
