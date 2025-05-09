From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: add port option
Date: Fri, 09 May 2025 23:53:20 +0000
Message-ID: <405728.patch.3b0d73fc6da3@nixpkgs.nixlore.dev>
In-Reply-To: <405728@nixpkgs.nixlore.dev>
References: <405728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405728/commits/3b0d73fc6da38b0b5182c43a5d90ce9f5c4281bd
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 24 ++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 34f2e8a4de2f..c53e13713f5f 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -73,8 +73,12 @@ let
     acl badnetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
 
     options {
-      listen-on { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };
-      listen-on-v6 { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6} };
+      listen-on port ${toString cfg.listenOnPort} { ${
+        lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn
+      } };
+      listen-on-v6 port ${toString cfg.listenOnIpv6Port} { ${
+        lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6
+      } };
       allow-query-cache { cachenetworks; };
       blackhole { badnetworks; };
       forward ${cfg.forward};
@@ -196,6 +200,14 @@ in
         '';
       };
 
+      listenOnPort = lib.mkOption {
+        default = 53;
+        type = lib.types.port;
+        description = ''
+          Port to listen on.
+        '';
+      };
+
       listenOnIpv6 = lib.mkOption {
         default = [ "any" ];
         type = lib.types.listOf lib.types.str;
@@ -204,6 +216,14 @@ in
         '';
       };
 
+      listenOnIpv6Port = lib.mkOption {
+        default = 53;
+        type = lib.types.port;
+        description = ''
+          Ipv6 port to listen on.
+        '';
+      };
+
       directory = lib.mkOption {
         type = lib.types.str;
         default = "/run/named";
