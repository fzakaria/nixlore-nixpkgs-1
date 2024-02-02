From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 02 Feb 2024 14:52:03 +0000
Message-ID: <282912.c1924039939@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1924039939
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I assumed the same but didn't have time to test that day.

Unfortunately ran into a bunch of infinite recursion issues trying to use fetchers from `pkgs` for the PR and then import the module and then a bunch of network errors trying to use `builtins.fetchGit` but eventually got it to work.

Can confirm that with this diff debug mode is working:

Note that `DEBUG` is not a boolean due to `apply = boolToPython;`, and I removed `buildEnv` as it was unused.

```diff
diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index 1d439f162313..d0a211992fc1 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -1,4 +1,4 @@
-{ config, lib, options, pkgs, buildEnv, ... }:
+{ config, lib, options, pkgs, ... }:
 
 with lib;
 
@@ -213,8 +213,7 @@ in
           preStart = ''
             ${pkg}/opt/healthchecks/manage.py collectstatic --no-input
             ${pkg}/opt/healthchecks/manage.py remove_stale_contenttypes --no-input
-            ${pkg}/opt/healthchecks/manage.py compress
-          '';
+          '' + lib.optionalString (cfg.settings.DEBUG != "True") "${pkg}/opt/healthchecks/manage.py compress";
 
           serviceConfig = commonConfig // {
             Restart = "always";
```
