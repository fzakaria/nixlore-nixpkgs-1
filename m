From: "Philipp Conrad" <philipp8101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: allow only valid names in the Nickname option
Date: Fri, 04 Apr 2025 11:49:50 +0000
Message-ID: <396009.patch.88b69de507a0@nixpkgs.nixlore.dev>
In-Reply-To: <396009@nixpkgs.nixlore.dev>
References: <396009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396009/commits/88b69de507a014694e2a0f0bf86e0992901f6eb6
X-GitHub-Login: philipp8101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index f1e27cbaa256..0c6002c396b1 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1055,7 +1055,11 @@ in
           options.MaxClientCircuitsPending = optionInt "MaxClientCircuitsPending";
           options.NATDPort = optionIsolablePorts "NATDPort";
           options.NewCircuitPeriod = optionInt "NewCircuitPeriod";
-          options.Nickname = optionString "Nickname";
+          options.Nickname = lib.mkOption {
+            type = with lib.types; nullOr (strMatching "^[a-zA-Z0-9]{1,19}$");
+            default = null;
+            description = (descriptionGeneric "Nickname");
+          };
           options.ORPort = optionORPort "ORPort";
           options.OfflineMasterKey = optionBool "OfflineMasterKey";
           options.OptimisticData = optionBool "OptimisticData"; # default is null and like "auto"
