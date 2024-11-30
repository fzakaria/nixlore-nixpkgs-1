From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Sat, 30 Nov 2024 12:57:53 +0000
Message-ID: <336412.rc1864246934@nixpkgs.nixlore.dev>
In-Reply-To: <336412.patch.3c2e82337dd2@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.patch.3c2e82337dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1864246934
X-GitHub-Login: m1cr0man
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

httpd-config-reload only needs permission for the certs because we do the config test in [ExecStartPre](https://github.com/NixOS/nixpkgs/pull/336412/files#diff-c4e76be6d8d687a02103da358697dd78a98738f3a1bc20c52b3a00fbccf2e6a9R813).

What we could do instead is change the ExecReload entry for httpd itself to run the config test followed by the actual reload, by providing a list of commands (Which get expanded into multiple ExecReload statements). Then we can remove the change on this line.
