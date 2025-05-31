From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s.tests: fix eval
Date: Sat, 31 May 2025 21:49:41 +0000
Message-ID: <412769.patch.ef44d95de59a@nixpkgs.nixlore.dev>
In-Reply-To: <412769@nixpkgs.nixlore.dev>
References: <412769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412769/commits/ef44d95de59aba45c0bfba799fe0ab724aa0607c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24134e86b7efc45f8dc9a4445d4c7ff55748731e)
---
 nixos/tests/k3s/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
index 5240f029139f..8d4203c1fb79 100644
--- a/nixos/tests/k3s/default.nix
+++ b/nixos/tests/k3s/default.nix
@@ -8,7 +8,7 @@ let
     n: _: lib.strings.hasPrefix "k3s_" n && (builtins.tryEval pkgs.${n}).success
   ) pkgs;
 in
-lib.recurseIntoAttrs {
+{
   airgap-images = lib.mapAttrs (
     _: k3s: import ./airgap-images.nix { inherit system pkgs k3s; }
   ) allK3s;
