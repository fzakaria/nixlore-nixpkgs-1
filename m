From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/k3s: get tests working again
Date: Sat, 17 May 2025 04:43:20 +0000
Message-ID: <407810.patch.727809f534ff@nixpkgs.nixlore.dev>
In-Reply-To: <407810@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810/commits/727809f534ff37bb5e4486084a7125b04a175373
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the attributes fetched throw, so tryEval them. Recurse into the
attribute set to pick up all the tests.
---
 nixos/tests/k3s/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
index 4ee3cb760b39..5240f029139f 100644
--- a/nixos/tests/k3s/default.nix
+++ b/nixos/tests/k3s/default.nix
@@ -4,9 +4,11 @@
   lib ? pkgs.lib,
 }:
 let
-  allK3s = lib.filterAttrs (n: _: lib.strings.hasPrefix "k3s_" n) pkgs;
+  allK3s = lib.filterAttrs (
+    n: _: lib.strings.hasPrefix "k3s_" n && (builtins.tryEval pkgs.${n}).success
+  ) pkgs;
 in
-{
+lib.recurseIntoAttrs {
   airgap-images = lib.mapAttrs (
     _: k3s: import ./airgap-images.nix { inherit system pkgs k3s; }
   ) allK3s;
