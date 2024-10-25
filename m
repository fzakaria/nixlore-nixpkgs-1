From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fastnetmon-advanced: set dbus implementation to dbus-broker
Date: Fri, 25 Oct 2024 09:05:42 +0000
Message-ID: <351123.patch.b9846d0c7a0a@nixpkgs.nixlore.dev>
In-Reply-To: <351123@nixpkgs.nixlore.dev>
References: <351123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351123/commits/b9846d0c7a0aea572cebb63f895415984b089497
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes "Failed to restart gobgp.service: Transport endpoint is not connected"

Fixes the nixos test

Change-Id: I96fe6ce8e69ec3038b349d45a8046ed93333dddb
---
 nixos/modules/services/networking/fastnetmon-advanced.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
index 26e8ad8b76d9..d534c7fbc058 100644
--- a/nixos/modules/services/networking/fastnetmon-advanced.nix
+++ b/nixos/modules/services/networking/fastnetmon-advanced.nix
@@ -160,6 +160,8 @@ in {
         }
       });
     '';
+    # dbus/polkit with DynamicUser is broken with the default implementation
+    services.dbus.implementation = "broker";
 
     # We don't use the existing gobgp NixOS module and package, because the gobgp
     # version might not be compatible with fastnetmon. Also, the service name
