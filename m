From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] lib/systems: remove obsolete `KS8851_MLL` workaround
Date: Wed, 25 Jun 2025 14:28:42 +0000
Message-ID: <419895.patch.46948b84e35e@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/46948b84e35eeb6b4f2ba9649a367e763cfbdb59
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by 51bb08dd04a05035a64504faa47651d36b0f3125 upstream,
which is in all our supported kernels ≥ 5.12.
---
 lib/systems/platforms.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 263617ffd9fb..19be02d15331 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -304,13 +304,6 @@ rec {
       autoModules = true;
       preferBuiltin = true;
       target = "zImage";
-      extraConfig = ''
-        # >=5.12 fails with:
-        # drivers/net/ethernet/micrel/ks8851_common.o: in function `ks8851_probe_common':
-        # ks8851_common.c:(.text+0x179c): undefined reference to `__this_module'
-        # See: https://lore.kernel.org/netdev/20210116164828.40545-1-marex@denx.de/T/
-        KS8851_MLL y
-      '';
     };
     gcc = {
       # Some table about fpu flags:
