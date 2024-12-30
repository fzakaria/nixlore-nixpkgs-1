From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matter-server: allow AF_UNIX sockets for dbus connections
Date: Mon, 30 Dec 2024 20:53:56 +0000
Message-ID: <369485.patch.3f044f4ec2bb@nixpkgs.nixlore.dev>
In-Reply-To: <369485@nixpkgs.nixlore.dev>
References: <369485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369485/commits/3f044f4ec2bbf17fc350f7199bca3bd1adca637b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for establishing bluetooth connections over dbus and
bluez.

(cherry picked from commit 2a7d47f814593861630dbb17ed3e155499a37fd5)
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
