From: "William McKinnon" <contact@willmckinnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing: add device.<name>.introducer option
Date: Fri, 20 Oct 2023 03:22:02 +0000
Message-ID: <262191.patch.93366a872bbd@nixpkgs.nixlore.dev>
In-Reply-To: <262191@nixpkgs.nixlore.dev>
References: <262191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262191/commits/93366a872bbdd53adc90caffc9da06584cf16543
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index c4b2d0e80f9b..b7ee3ff93380 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -287,6 +287,15 @@ in {
                     '';
                   };
 
+                  introducer = mkOption {
+                  type = types.bool;
+                  default = false;
+                  description = mdDoc ''
+                    Automatically add new devices connected to this device.
+                    See <https://docs.syncthing.net/users/introducer.html>.
+                  '';
+                  };
+
                 };
               }));
             };
