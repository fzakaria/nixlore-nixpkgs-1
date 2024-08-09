From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 09 Aug 2024 20:17:52 +0000
Message-ID: <324911.rc1712136101@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1712136101
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,925 @@
> [...]
> +          You have allocated more memory to dom0 than virtualisation.xen.dom0Resources.maxMemory
> +          allows for. Please increase the maximum memory limit, or decrease the default memory allocation.
> +        '';
> +      }
> +      {
> +        assertion = if cfg.debug then if cfg.trace then true else false else true;
> +        message = "Xen's debugging features are enabled, but logging is disabled. This is most likely not what you want.";
> +      }

`debug` without `trace` makes no sense in any situation, so a warning would allow the user to see undefined behaviour. 

I agree that it should be enabled by default though if `debug` is enabled. I'll keep the assertion so nobody `lib.mkForces` it
