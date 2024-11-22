From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 22 Nov 2024 14:50:00 +0000
Message-ID: <336412.rc1854031175@nixpkgs.nixlore.dev>
In-Reply-To: <336412.rc1853783107@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.rc1853783107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1854031175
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

I'd be really surprised if this is caused by a missing attribute, the test suite would have failed. Did the tests run on this PR?
