From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-containers: fix shellcheck failure when using systemd.enableStrictShellChecks
Date: Wed, 19 Feb 2025 09:23:07 +0000
Message-ID: <383284.patch.2ae430fe8073@nixpkgs.nixlore.dev>
In-Reply-To: <383284@nixpkgs.nixlore.dev>
References: <383284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383284/commits/2ae430fe80738da284cc7e488b9e4bee921952a5
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index d2abb17f447d..9c80cad2c9f5 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -84,6 +84,7 @@ let
   nspawnExtraVethArgs = (name: cfg: "--network-veth-extra=${name}");
 
   startScript = cfg:
+    # bash
     ''
       # Declare root explicitly to avoid shellcheck warnings, it comes from the env
       declare root
@@ -118,7 +119,7 @@ let
       NIX_BIND_OPT=""
       if [ -n "$PRIVATE_USERS" ]; then
         extraFlags+=("--private-users=$PRIVATE_USERS")
-        if [ "$PRIVATE_USERS" = "pick" ] || ( [ "$PRIVATE_USERS" != "identity" ] && [ "$PRIVATE_USERS" -gt 0 ] ); then
+        if [ "$PRIVATE_USERS" = "pick" ] || { [ "$PRIVATE_USERS" != "identity" ] && [ "$PRIVATE_USERS" -gt 0 ]; }; then
           # when user namespacing is enabled, we use `idmap` mount option
           # so that bind mounts under /nix get proper owner (and not nobody/nogroup).
           NIX_BIND_OPT=":idmap"
