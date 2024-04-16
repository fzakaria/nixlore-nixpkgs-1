From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Tue, 16 Apr 2024 09:30:13 +0000
Message-ID: <303733.c2058651932@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#issuecomment-2058651932
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `"Pleroma.Upload"` and `base_url` might need a `defaultText`, but it's odd that it was not caught by tests, maybe the state version for testing was 24.05, so the null was fine?
> 
> Can you send a fix and ping me?

something like this might work, couldn't figure out how to reproduce the issue locally so I'm not sure:
```diff
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index b2b2c53f2fce..6f16eec9d8ee 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -777,6 +777,11 @@ in {
                     default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
                               else null;
+                    defaultText = literalExpression ''
+                      if lib.versionOlder config.system.stateVersion "24.05"
+                      then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
+                      else null;
+                    '';
                     description = mdDoc ''
                       Base path which uploads will be stored at.
                       Whilst this can just be set to a subdirectory of the main domain, it is now recommended to use a different subdomain.
@@ -818,6 +823,11 @@ in {
                     default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
                               else null;
+                    defaultText = literalExpression ''
+                      if lib.versionOlder config.system.stateVersion "24.05"
+                      then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
+                      else null;
+                    '';
                     description = mdDoc ''
                       Base path for the media proxy.
                       Whilst this can just be set to a subdirectory of the main domain, it is now recommended to use a different subdomain.
```

I'll have more time to look after work. This should probably also be added to the original pr if it works.

@mweinelt
