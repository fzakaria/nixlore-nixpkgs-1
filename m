From: "PeterSchlangsen" <PeterSchlangsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stash: fix applying passwordFile, plugins, and scrapers options and settings.stash example
Date: Sun, 09 Nov 2025 14:47:06 +0000
Message-ID: <380462.c3508422432@nixpkgs.nixlore.dev>
In-Reply-To: <380462@nixpkgs.nixlore.dev>
References: <380462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380462#issuecomment-3508422432
X-GitHub-Login: PeterSchlangsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this module with these fixes applied locally and it still doesn't work. There are some things that I found:

https://github.com/NixOS/nixpkgs/blob/d5cd9af5d3af8a057ab9a776bb4885743bbb138a/nixos/modules/services/web-apps/stash.nix#L142-L151

This default leads to the following error on evaluation:
```
error:
       … while evaluating the attribute 'value'
         at /nix/store/98fgx1iln5lv07sakqba4c1yw90ifsdg-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.stash.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/98fgx1iln5lv07sakqba4c1yw90ifsdg-source/lib/modules.nix:1189:5:
         1188|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1189|     mergedValue =
             |     ^
         1190|       if isDefined then

       … while evaluating definitions from `/nix/store/4n7r2l62q3mj2whbhr39brx0xqdw6w9i-source/modules/stash.nix, via option flake.modules.nixos.stash':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot convert a function to JSON
       at /nix/store/55z53i8nflvx4y9662rc0b6xb9y43b66-source/lib/types.nix:1093:15:
         1092|             __functor =
         1093|               _: callerArgs:
             |               ^
         1094|               (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (
```
Setting it to `ui.frontPageContent = [ { } ];` at least circumvents the issue.

In the service's ExecStartPre: https://github.com/NixOS/nixpkgs/blob/d5cd9af5d3af8a057ab9a776bb4885743bbb138a/nixos/modules/services/web-apps/stash.nix#L515-L527

This overwrites the mutable settings every service (re)start with its own because the first condition is enough as this is an or test. I assume the intention is to not overwrite existing files; then the `||` should be an `&&`.

Just below that:

https://github.com/NixOS/nixpkgs/blob/d5cd9af5d3af8a057ab9a776bb4885743bbb138a/nixos/modules/services/web-apps/stash.nix#L530-L537

An empty `cfg.scrapers` or `cfg.plugins` (the default) with mutable plugins or scrapers will create funky symlinks to the main directory's file names but located at root (e.g. `/var/lib/stash/scrapers/blobs -> /blobs`). I think the same fix that's in this commit for other variables already should also be applied here, e.g.
```nix
+ optionalString (cfg.mutablePlugins && cfg.plugins != "") ''
  install -d ${cfg.settings.plugins_path}
  ls ${cfg.plugins} | xargs -I{} ln -sf '${cfg.plugins}/{}' ${cfg.settings.plugins_path}
''
+ optionalString (cfg.mutableScrapers && cfg.scrapers != "") ''
  install -d ${cfg.settings.scrapers_path}
  ls ${cfg.scrapers} | xargs -I{} ln -sf '${cfg.scrapers}/{}' ${cfg.settings.scrapers_path}
'
```
Then there's the issue with mutable python scrapers and plugins that they fail with `ModuleNotFoundError: No module named 'stashapi'`. I have no idea how to solve that though, maybe I'll try packaging the required module in the coming days.
