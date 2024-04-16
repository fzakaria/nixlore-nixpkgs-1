From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Tue, 16 Apr 2024 12:41:33 +0000
Message-ID: <303733.c2058999667@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#issuecomment-2058999667
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > couldn't figure out how to reproduce the issue locally
> 
> In nixpkgs checkout you simply run e.g.
> 
> ```shell
> nix build -f nixos/release.nix options
> ```
> 
> EDIT: or generally, if I should follow the linked Hydra job more precisely, it would be a bit longer equivalent:
> 
> ```shell
> nix build -f nixos/release-combined.nix nixos.options
> ```

Thanks, did reveal a small issue with my fix, but this seems to work:
```diff
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index b2b2c53f2fce..6cc93194961c 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -777,6 +777,11 @@ in {
                     default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
                               else null;
+                    defaultText = literalExpression ''
+                      if lib.versionOlder config.system.stateVersion "24.05"
+                      then "$\{httpConf.scheme}://$\{httpConf.host}:$\{builtins.toString httpConf.port}/media/"
+                      else null;
+                    '';
                     description = mdDoc ''
                       Base path which uploads will be stored at.
                       Whilst this can just be set to a subdirectory of the main domain, it is now recommended to use a different subdomain.
@@ -809,6 +814,7 @@ in {
                 enabled = mkOption {
                     type = types.bool;
                     default = false;
+                    defaultText = literalExpression "false";
                     description = mdDoc ''
                       Whether to enable proxying of remote media through the instance's proxy.
                     '';
@@ -818,6 +824,11 @@ in {
                     default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
                               else null;
+                    defaultText = literalExpression ''
+                      if lib.versionOlder config.system.stateVersion "24.05"
+                      then "$\{httpConf.scheme}://$\{httpConf.host}:$\{builtins.toString httpConf.port}/media/"
+                      else null;
+                    '';
                     description = mdDoc ''
                       Base path for the media proxy.
                       Whilst this can just be set to a subdirectory of the main domain, it is now recommended to use a different subdomain.
```
