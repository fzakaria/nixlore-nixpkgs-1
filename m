From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netclient: fix firewall detection
Date: Mon, 15 Jan 2024 14:39:32 +0000
Message-ID: <281151.patch.24f1eb830190@nixpkgs.nixlore.dev>
In-Reply-To: <281151@nixpkgs.nixlore.dev>
References: <281151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281151/commits/24f1eb8301904cb5543db0526fe2090be796cb88
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netclient.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
index 43b8f07cca04..b6eed3a6fbb0 100644
--- a/nixos/modules/services/networking/netclient.nix
+++ b/nixos/modules/services/networking/netclient.nix
@@ -22,6 +22,10 @@ in
         Restart = "on-failure";
         RestartSec = "15s";
       };
+
+      # required for detection of available firewall, then using node as Ingress/Egress hosts
+      # see https://github.com/gravitl/netclient/blob/51f4458db0a5560d102d337a342567cb347399a6/config/config.go#L430-L443
+      path = let fw = config.networking.firewall; in lib.optionals fw.enable [ fw.package ];
     };
   };
 }
