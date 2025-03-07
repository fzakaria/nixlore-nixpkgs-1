From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: fix shell error when privateUsers=no
Date: Fri, 07 Mar 2025 01:01:53 +0000
Message-ID: <387773.patch.6c2a7e18ce56@nixpkgs.nixlore.dev>
In-Reply-To: <387773@nixpkgs.nixlore.dev>
References: <387773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387773/commits/6c2a7e18ce563b52f8224ddf9142fbac68c57545
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can only use `-gt` if the lhs is actually a number, else gives the
error: `[: no: integer expression expected`. Rather than assuming
(incorrectly) that anything other than `pick` or `identity` must be a
number, just check if it is actually a number.
---
 nixos/modules/virtualisation/nixos-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 9e999e479638..76d778e50b8e 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -118,7 +118,7 @@ let
       NIX_BIND_OPT=""
       if [ -n "$PRIVATE_USERS" ]; then
         extraFlags+=("--private-users=$PRIVATE_USERS")
-        if [ "$PRIVATE_USERS" = "pick" ] || { [ "$PRIVATE_USERS" != "identity" ] && [ "$PRIVATE_USERS" -gt 0 ]; }; then
+        if [ "$PRIVATE_USERS" = "pick" ] || { [ "$PRIVATE_USERS" =~ '^[0-9]+$' ] && [ "$PRIVATE_USERS" -gt 0 ]; }; then
           # when user namespacing is enabled, we use `idmap` mount option
           # so that bind mounts under /nix get proper owner (and not nobody/nogroup).
           NIX_BIND_OPT=":idmap"
