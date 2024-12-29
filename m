From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matter-server: allow AF_UNIX sockets for dbus connections
Date: Sun, 29 Dec 2024 18:18:29 +0000
Message-ID: <369203.patch.2a7d47f81459@nixpkgs.nixlore.dev>
In-Reply-To: <369203@nixpkgs.nixlore.dev>
References: <369203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369203/commits/2a7d47f814593861630dbb17ed3e155499a37fd5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for establishing bluetooth connections over dbus and
bluez.
---
 nixos/modules/services/home-automation/matter-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
index b05991148c4e..d01b70e89c14 100644
--- a/nixos/modules/services/home-automation/matter-server.nix
+++ b/nixos/modules/services/home-automation/matter-server.nix
@@ -109,6 +109,7 @@ in
           "AF_INET"
           "AF_INET6"
           "AF_NETLINK"
+          "AF_UNIX"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
