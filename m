From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: fix mDNS name resolution
Date: Thu, 18 Jan 2024 16:55:11 +0000
Message-ID: <281819.patch.c5e9055054b5@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819/commits/c5e9055054b53c7f7a614cfe5d6a658f2d456028
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying Avahi program was updated in 23.11, but it changed the
names of "mdns_minimal" to "mdns4_minimal" and "mdns6_minimal". This is
fixed in unstable, but for 23.11 it means there is a regression since
DNS name resolution for mDNS hosts (e.g., foo.local) won't work any
more.

This changeset fixes the issue by using the new configuration syntax.
---
 nixos/modules/services/networking/avahi-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index bdbf9aad9acc..7f407f154080 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -265,7 +265,7 @@ in
 
     system.nssModules = optional cfg.nssmdns pkgs.nssmdns;
     system.nssDatabases.hosts = optionals cfg.nssmdns (mkMerge [
-      (mkBefore [ "mdns_minimal [NOTFOUND=return]" ]) # before resolve
+      (mkBefore [ "mdns4_minimal [NOTFOUND=return] mdns6_minimal [NOTFOUND=return]" ]) # before resolve
       (mkAfter [ "mdns" ]) # after dns
     ]);
 
