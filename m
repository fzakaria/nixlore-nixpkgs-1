From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Fri, 21 Jun 2024 04:07:32 +0000
Message-ID: <320836.rc1648387606@nixpkgs.nixlore.dev>
In-Reply-To: <320836.rc1647939220@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev> <320836.rc1647939220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#discussion_r1648387606
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -267,6 +265,12 @@ in {
> [...]
>            '';
>          }
> +        { assertion = cfg.enableNginx -> cfg.host != null;
> +          message = ''
> +            Nginx is enabled to serve the bluemap webapp, but you have not assigned a host
> +            to use. You can do this by setting `services.bluemap.host = "hostname"`.
> +          '';
> +        }

Right you are. I tested this out, and the error that results when your suggestion is applied is this:

```
error:
       … while calling the 'head' builtin
         at /nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'
         at /nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/lib/modules.nix:809:9:
          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services':

       … while evaluating definitions from `/nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/nixos/modules/security/acme':

       … while evaluating the option `security.acme.certs':

       … while evaluating definitions from `/nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/nixos/modules/services/web-servers/nginx/default.nix':

       … while evaluating the option `services.nginx.virtualHosts':

       … while evaluating definitions from `/nix/store/9gsbvj93aqfffkslk9fsrw3af78s1kz7-source/nixos/modules/services/web-servers/bluemap.nix':

       … while evaluating the option `services.bluemap.host':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.bluemap.host' is used but not defined.
```

That's definitely good enough.
