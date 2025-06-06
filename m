From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: add `package` option
Date: Fri, 06 Jun 2025 11:15:27 +0000
Message-ID: <411451.rc2132009446@nixpkgs.nixlore.dev>
In-Reply-To: <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
References: <411451@nixpkgs.nixlore.dev> <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411451#discussion_r2132009446
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -94,7 +97,7 @@ in
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
>          CacheDirectory = "dnscrypt-proxy";
>          DynamicUser = true;
> -        ExecStart = "${pkgs.dnscrypt-proxy}/bin/dnscrypt-proxy -config ${cfg.configFile}";
> +        ExecStart = "${lib.getExe cfg.package} -config ${cfg.configFile}";

nit: this can live in a separate commit
