From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Tue, 25 Jun 2024 10:51:08 +0000
Message-ID: <319348.rc1652531065@nixpkgs.nixlore.dev>
In-Reply-To: <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
References: <319348@nixpkgs.nixlore.dev> <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348#discussion_r1652531065
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
> @@ -0,0 +1,361 @@
> [...]
> +          '';
> +        }
> +      ];
> +    };
> +
> +    services.nginx.virtualHosts = lib.mkIf (cfg.reverseProxy.enable && cfg.reverseProxy.webserver ? nginx) {
> +      ${cfg.settings.url} = lib.mkMerge [
> +        cfg.reverseProxy.webserver.nginx

Setting `reverseProxy.webserver.nginx.enableACME = true` results in the error
```
A definition for option `systemd.services."acme-https://example.com".after."[definition 1-entry 5]"' is not of type `string matching the pattern [a-zA-Z0-9@%:_.\-]+[.](service|socket|device|mount|automount|swap|target|path|timer|scope|slice)
```

I believe this is the case because the name of the Nginx virtualHost should not include the protocol (`http://` or `https://`). This could be fixed by either removing these prefixes from `cfg.settings.url` when using it as the virtualHost name, or by exposing seperate options for setting the protocol and the domain name itself.

The first option seems very error prone, but the second option does not integrate into the existing configuration system of simply parsing configuration options from `settings`.

I'll test a few different options to try to resolve this and see what feels and works best.
