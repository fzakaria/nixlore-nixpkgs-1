From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 06 Dec 2024 03:18:37 +0000
Message-ID: <336412.rc1872515362@nixpkgs.nixlore.dev>
In-Reply-To: <336412.rc1864246934@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.rc1864246934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1872515362
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -641,10 +643,10 @@ in
>          '';
>        }
>      ] ++ map (name: mkCertOwnershipAssertion {
> -      inherit (cfg) group user;
>        cert = config.security.acme.certs.${name};
>        groups = config.users.groups;
> -    }) dependentCertNames;
> +      services = [ config.systemd.services.httpd ] ++ lib.optional (vhostCertNames != []) config.systemd.services.httpd-config-reload;

I opened a simple PR to fix just the assert message: https://github.com/NixOS/nixpkgs/pull/362271

I didn't take your commit, instead made a PR to go a step further and remove the `*-config-reload` services: https://github.com/NixOS/nixpkgs/pull/362296
