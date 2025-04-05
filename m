From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: fix shell error when privateUsers=no
Date: Sat, 05 Apr 2025 01:26:17 +0000
Message-ID: <396174.patch.9d3a171dbf35@nixpkgs.nixlore.dev>
In-Reply-To: <396174@nixpkgs.nixlore.dev>
References: <396174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396174/commits/9d3a171dbf3517201a1e6d60ebc31b26d4758eb1
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details in #387773.
---
 nixos/modules/virtualisation/nixos-containers.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 14d25ac76569..e5a0d37d6a9c 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -122,9 +122,12 @@ let
     NIX_BIND_OPT=""
     if [ -n "$PRIVATE_USERS" ]; then
       extraFlags+=("--private-users=$PRIVATE_USERS")
-      if [ "$PRIVATE_USERS" = "pick" ] || { [ "$PRIVATE_USERS" != "identity" ] && [ "$PRIVATE_USERS" -gt 0 ]; }; then
-        # when user namespacing is enabled, we use `idmap` mount option
-        # so that bind mounts under /nix get proper owner (and not nobody/nogroup).
+      if [[
+        "$PRIVATE_USERS" = "pick"
+        || ("$PRIVATE_USERS" =~ ^[[:digit:]]+$ && "$PRIVATE_USERS" -gt 0)
+      ]]; then
+        # when user namespacing is enabled, we use `idmap` mount option so that
+        # bind mounts under /nix get proper owner (and not nobody/nogroup).
         NIX_BIND_OPT=":idmap"
       fi
     fi
