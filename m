From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/consul: add setting
Date: Wed, 28 Feb 2024 12:17:06 +0000
Message-ID: <292074.patch.945aab095259@nixpkgs.nixlore.dev>
In-Reply-To: <292074@nixpkgs.nixlore.dev>
References: <292074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292074/commits/945aab095259ed90a6cb1300bf63915154074403
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add support for specifying a client_addr
---
 nixos/modules/services/networking/consul.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 1a0910fc9344..1b1dc8cd2507 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -72,6 +72,14 @@ in
             The name of the interface to pull the bind_addr from.
           '';
         };
+
+        client = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc ''
+            The name of the interface to pull an additional client_addr from.
+          '';
+        };
       };
 
       forceAddrFamily = mkOption {
@@ -205,6 +213,7 @@ in
             "-4"
           else
             "";
+          prefix = name: if name == "client" then "127.0.0.1 " else "";
         in ''
           mkdir -m 0700 -p ${dataDir}
           chown -R consul ${dataDir}
@@ -233,7 +242,7 @@ in
         ''
         + concatStrings (flip mapAttrsToList cfg.interface (name: i:
           optionalString (i != null) ''
-            echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
+            echo "$delim \"${name}_addr\": \"${prefix name}$(getAddr "${i}")\"" >> /etc/consul-addrs.json
             delim=","
           ''))
         + ''
