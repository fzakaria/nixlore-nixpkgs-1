From: "Sven Friedrich" <sven@autumnal.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: allow configuring RTTSec for CAKE qdisc
Date: Fri, 02 Feb 2024 08:29:39 +0000
Message-ID: <285737.patch.cd75ec216aad@nixpkgs.nixlore.dev>
In-Reply-To: <285737@nixpkgs.nixlore.dev>
References: <285737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285737/commits/cd75ec216aadbcec5b3b9a96897d2a1247b24713
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index a7399bd55e77..f2c226ed227c 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1297,6 +1297,7 @@ let
           "Wash"
           "SplitGSO"
           "AckFilter"
+          "RTTSec"
         ])
         (assertValueOneOf "AutoRateIngress" boolValues)
         (assertInt "OverheadBytes")
