From: "Andrej Utz" <andrej.utz@oth-regensburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhcpcd: ignore WireGuard interfaces
Date: Mon, 07 Apr 2025 14:45:13 +0000
Message-ID: <396836.patch.349446a31257@nixpkgs.nixlore.dev>
In-Reply-To: <396836@nixpkgs.nixlore.dev>
References: <396836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396836/commits/349446a312572581558335be9a18c6b067543f5d
X-GitHub-Login: xentec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WireGuard is layer-3 only (Sec. 1 [1]), so such interfaces won't work at
all without an initial IP. Therefore `dhcpcd` is not only useless here,
but may add undesireable side effects (#260402, [2]).

[1]: https://www.wireguard.com/papers/wireguard.pdf
[2]: https://github.com/cprussin/dotfiles/commit/5a7b955d5c0b8499769f3c5c58e578bab015ffab

Signed-off-by: Andrej Utz <andrej.utz@oth-regensburg.de>
---
 nixos/modules/services/networking/dhcpcd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 308ae1278a1b..f74887d3f7b5 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -32,6 +32,7 @@ let
       ) (lib.attrValues config.networking.vswitches)
     )
     ++ lib.concatLists (lib.attrValues (lib.mapAttrs (n: v: v.interfaces) config.networking.bonds))
+    ++ lib.attrNames config.networking.wireguard.interfaces
     ++ config.networking.dhcpcd.denyInterfaces;
 
   arrayAppendOrNull =
