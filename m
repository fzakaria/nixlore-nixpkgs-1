From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 10:54:48 +0000
Message-ID: <287923.c2134924909@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2134924909
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the remaining issue was.. forgetting parenthesis.

This diff works perfectly for me and creates the correct config files, as far as I can tell.

```diff
diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 1cf5586ace8e..b67981578031 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -7,7 +7,7 @@
 }:
 let
   cfg = config.services.qbittorrent;
-  inherit (builtins) concatStringsSep isAttrs;
+  inherit (builtins) concatStringsSep isAttrs isString;
   inherit (lib)
     literalExpression
     getExe
@@ -16,8 +16,9 @@ let
     mkPackageOption
     mkIf
     maintainers
-    mapAttrsToList
     escape
+    collect
+    mapAttrsRecursive
     ;
   inherit (lib.types)
     str
@@ -31,14 +32,18 @@ let
     mkKeyValue =
       let
         sep = "=";
       in
       k: v:
-      if isAttrs v then
-        concatStringsSep "\n" (
-          mapAttrsToList (k2: v2: "${escape [ sep ] "${k}\\${k2}"}${sep}${mkValueStringDefault { } v2}") v
-        )
-      else
-        mkKeyValueDefault { } sep k v;
+        if isAttrs v then
+          concatStringsSep "\n"
+            (
+              collect
+                isString
+                (mapAttrsRecursive (path: value: "${escape [ sep ] (concatStringsSep "\\" ([ k ] ++ path))}${sep}${mkValueStringDefault {} value}") v)
+            )
+        else
+          mkKeyValueDefault { } sep k v;
   };
 in
 {

```

With this diff, I was able to have this config

```nix
{
  services.qbittorrent = {
    enable = true;
    torrentingPort = 43862;
    serverConfig = {
      BitTorrent = {
        Session = {
          DisableAutoTMMTriggers = {
            CategorySavePathChanged = false;
            DefaultSavePathChanged = false;
          };
        };
      };
      Network = {
        Proxy = {
          HostnameLookupEnabled = false;
          Profiles = {
            BitTorrent = true;
            Misc = true;
            RSS = true;
          };
        };
      };
    };
  };
}
```

produce this config file

```ini
[BitTorrent]
Session\DisableAutoTMMTriggers\CategorySavePathChanged=false
Session\DisableAutoTMMTriggers\DefaultSavePathChanged=false

[Network]
Proxy\HostnameLookupEnabled=false
Proxy\Profiles\BitTorrent=true
Proxy\Profiles\Misc=true
Proxy\Profiles\RSS=true
```
