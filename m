From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/hylafax: use `getExe'`
Date: Fri, 24 Jan 2025 15:20:18 +0000
Message-ID: <376418.patch.455c195fe452@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/455c195fe4522173694f3a30f3fa214c2aa4a5d1
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...for a few coreutils invocations.
---
 nixos/modules/services/networking/hylafax/modem-default.nix | 6 +++---
 nixos/modules/services/networking/hylafax/options.nix       | 5 +++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/hylafax/modem-default.nix b/nixos/modules/services/networking/hylafax/modem-default.nix
index 9251f9d048c3..7e6644417d40 100644
--- a/nixos/modules/services/networking/hylafax/modem-default.nix
+++ b/nixos/modules/services/networking/hylafax/modem-default.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 
 # see man:hylafax-config(5)
 
@@ -16,7 +16,7 @@
   SessionTracing = "0x78701";
   UUCPLockDir = "/var/lock";
 
-  SendPageCmd = "${pkgs.coreutils}/bin/false"; # prevent pager transmit
-  SendUUCPCmd = "${pkgs.coreutils}/bin/false"; # prevent UUCP transmit
+  SendPageCmd = lib.getExe' pkgs.coreutils "false"; # prevent pager transmit
+  SendUUCPCmd = lib.getExe' pkgs.coreutils "false"; # prevent UUCP transmit
 
 }
diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
index 237dbe30f319..876e9aae65c5 100644
--- a/nixos/modules/services/networking/hylafax/options.nix
+++ b/nixos/modules/services/networking/hylafax/options.nix
@@ -8,6 +8,7 @@
 let
 
   inherit (lib)
+    getExe'
     literalExpression
     mkDefault
     mkEnableOption
@@ -110,11 +111,11 @@ let
       # Otherwise, we use `false` to provoke
       # an error if hylafax tries to use it.
       c.sendmailPath = mkMerge [
-        (mkIfDefault noWrapper "${pkgs.coreutils}/bin/false")
+        (mkIfDefault noWrapper (getExe' pkgs.coreutils "false"))
         (mkIfDefault (!noWrapper) "${wrapperDir}/${program}")
       ];
       importDefaultConfig =
-        file: lib.attrsets.mapAttrs (lib.trivial.const mkDefault) (import file { inherit pkgs; });
+        file: lib.attrsets.mapAttrs (lib.trivial.const mkDefault) (import file { inherit lib pkgs; });
       c.commonModemConfig = importDefaultConfig ./modem-default.nix;
       c.faxqConfig = importDefaultConfig ./faxq-default.nix;
       c.hfaxdConfig = importDefaultConfig ./hfaxd-default.nix;
