From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 10 Jun 2025 18:48:52 +0000
Message-ID: <389071.rc2138568958@nixpkgs.nixlore.dev>
In-Reply-To: <389071.rc2001537746@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.rc2001537746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2138568958
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -215,238 +366,120 @@ in {
> [...]
> -            fastcgi_pass unix:${config.services.phpfpm.pools."bookstack".socket};
> -          '';
> -          "~ \\.(js|css|gif|png|ico|jpg|jpeg)$" = {
> -            extraConfig = "expires 365d;";
> +      virtualHosts.${cfg.hostname} = lib.mkMerge [
> +        cfg.nginx
> +        {
> +          root = lib.mkForce "${cfg.package}/public";

This is the exact error I get when I do that and try to run the test:
```sh
[genghiz@vulcan ~/Workspace/nixpkgs]% nix-build -A nixosTests.bookstack                                                              ⁕1 bookstack
error:
       … while evaluating the attribute 'drvPath'
         at /home/genghiz/Workspace/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.bookstackMysql.system.build.toplevel':

       … while evaluating definitions from `/home/genghiz/Workspace/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.bookstackMysql.warnings':

       … while evaluating definitions from `/home/genghiz/Workspace/nixpkgs/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.bookstackMysql.systemd.services.nginx.serviceConfig':

       … while evaluating definitions from `/home/genghiz/Workspace/nixpkgs/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.bookstackMysql.systemd.services.nginx.preStart':

       … while evaluating definitions from `/home/genghiz/Workspace/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix':

       … while evaluating the option `nodes.bookstackMysql.services.nginx.virtualHosts.localhost.root':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `nodes.bookstackMysql.services.nginx.virtualHosts.localhost.root` is defined both null and not null, in `/home/genghiz/Workspace/nixpkgs/nixos/modules/services/web-apps/bookstack.nix' and `/home/genghiz/Workspace/nixpkgs/nixos/modules/services/web-apps/bookstack.nix'.
```
