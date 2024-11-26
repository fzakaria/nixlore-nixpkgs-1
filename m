From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Tue, 26 Nov 2024 20:51:52 +0000
Message-ID: <336412.rc1859209397@nixpkgs.nixlore.dev>
In-Reply-To: <336412.rc1853783107@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.rc1853783107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1859209397
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1209,10 +1211,10 @@ in
>          '';
>        }
>      ] ++ map (name: mkCertOwnershipAssertion {
> -      inherit (cfg) group user;
>        cert = config.security.acme.certs.${name};
>        groups = config.users.groups;
> -    }) dependentCertNames;
> +      services = [ config.systemd.services.nginx ] ++ lib.optional (cfg.enableReload || vhostCertNames != []) config.systemd.services.nginx-config-reload;

Just ran into this as well. It's caused by `systemd.services.nginx-config-reload` not having a `serviceConfig.User` set here: https://github.com/NixOS/nixpkgs/blob/43f6a895e5169a1a5d35a7141e016ccfc828a28f/nixos/modules/services/web-servers/nginx/default.nix#L1322-L1343

The assertion failed in the first place because nginx didn't set the cert's group automatically. Normally, nginx sets the `group` of the certs it uses to its own `cfg.group`, but this only happens for certs "fully-managed" by nginx: https://github.com/NixOS/nixpkgs/blob/23e89b7da85c3640bbc2173fe04f4bd114342367/nixos/modules/services/web-servers/nginx/default.nix#L1357-L1358
The alternative (in order to use a single wildcard cert) is to set `virtualHosts.*.useACMEHost = "example.com";` instead, but that _doesn't_ trigger this update. To fix this and just do what nginx does to other certs, set `security.acme.certs."example.com".group = config.services.nginx.group;`.
