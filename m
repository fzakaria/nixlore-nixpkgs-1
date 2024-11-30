From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Sat, 30 Nov 2024 12:54:31 +0000
Message-ID: <336412.rc1864245961@nixpkgs.nixlore.dev>
In-Reply-To: <336412.rc1853783107@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.rc1853783107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1864245961
X-GitHub-Login: m1cr0man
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

@ThinkChaos Taking a step back from the assertion/attribute error itself, what is the value in applying mkCertOwnershipAssertion to nginx-config-reload.service? It does not interact with the certs explicitly, only nginx itself does.
