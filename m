From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pdns-recursor: configure as local resolver
Date: Sun, 15 Jun 2025 17:03:43 +0000
Message-ID: <417015.patch.ac4ce0327425@nixpkgs.nixlore.dev>
In-Reply-To: <417015@nixpkgs.nixlore.dev>
References: <417015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417015/commits/ac4ce0327425a2d3b219b08234598550686a473f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When pdns-recursor is enabled it should ideally be the default resolver
for the host as well. This is probably good for 95% of the use-cases out
there, and the default for unbound and kresd, but also bind and dnsmasq.
---
 nixos/modules/services/networking/pdns-recursor.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 04ae59b7fca9..581c206eb3c7 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -252,6 +252,8 @@ in
 
     environment.etc."/pdns-recursor/recursor.yml".source = configFile;
 
+    networking.resolvconf.useLocalResolver = lib.mkDefault true;
+
     services.pdns-recursor.yaml-settings = {
       incoming = mkDefaultAttrs {
         listen = cfg.dns.address;
