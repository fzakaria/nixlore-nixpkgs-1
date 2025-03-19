From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: add nixos module
Date: Wed, 19 Mar 2025 19:32:05 +0000
Message-ID: <391184.rc2004147264@nixpkgs.nixlore.dev>
In-Reply-To: <391184.rc2003815876@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev> <391184.rc2003815876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184#discussion_r2004147264
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ynetd.nix b/nixos/modules/services/misc/ynetd.nix
> @@ -0,0 +1,103 @@
> [...]
> +          -a ${instanceCfg.bindAddress} \
> +          -p ${toString instanceCfg.port} \
> +          -u ${instanceCfg.user} \
> +          ${optionalString (instanceCfg.workingDir != "") "-d ${instanceCfg.workingDir}"} \
> +          ${instanceCfg.extraFlags} \
> +          "${instanceCfg.command}"
> +      '';
> +      User = "root";

I think if I go through and model more of the flags I can dynamically apply some of the CAP for the unhardened ynetd. I'll go through and see how this looks
