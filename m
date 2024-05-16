From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/simplesamlphp: init
Date: Thu, 16 May 2024 16:59:48 +0000
Message-ID: <312251.rc1603733967@nixpkgs.nixlore.dev>
In-Reply-To: <312251.patch.3e14c44e21ee@nixpkgs.nixlore.dev>
References: <312251@nixpkgs.nixlore.dev> <312251.patch.3e14c44e21ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312251#discussion_r1603733967
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/simplesamlphp.nix b/nixos/modules/services/web-apps/simplesamlphp.nix
> @@ -0,0 +1,130 @@
> [...]
> +    services.phpfpm.pools = lib.mapAttrs' (
> +      phpfpmName: opts:
> +      lib.nameValuePair opts.phpfpmPool { phpEnv.SIMPLESAMLPHP_CONFIG_DIR = "${generateConfig opts}"; }
> +    ) cfg;
> +
> +    services.nginx.virtualHosts = lib.mapAttrs' (
> +      phpfpmName: opts:
> +      let

Please remove unneeded `let ... in` clause.
