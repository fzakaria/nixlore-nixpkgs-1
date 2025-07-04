From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] networking: provide hostname-debian by default
Date: Fri, 04 Jul 2025 03:49:52 +0000
Message-ID: <422270.patch.b84f8fdaa0a8@nixpkgs.nixlore.dev>
In-Reply-To: <422270@nixpkgs.nixlore.dev>
References: <422270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422270/commits/b84f8fdaa0a87b0fc4d50a471b4cf691f3b0e5e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is first and foremost to provide compat with scripts that call the
hostname executable to retrieve the hostname, an assumptions we probably
should not be breaking.
---
 nixos/modules/tasks/network-interfaces.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 0e5ceab3ab30..76f1262506d5 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1641,6 +1641,7 @@ in
     environment.systemPackages =
       [
         pkgs.host
+        pkgs.hostname-debian
         pkgs.iproute2
         pkgs.iputils
       ]
