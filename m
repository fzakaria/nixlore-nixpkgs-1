From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Sat, 12 Jul 2025 17:03:42 +0000
Message-ID: <372170.rc2202823587@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2202823587
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
> @@ -0,0 +1,63 @@
> [...]
> +      args = lib.mkOption {
> +        type = types.listOf pathOrStr;
> +        description = ''
> +          Arguments to pass to the `executable`.
> +        '';
> +        default = [ ];
> +      };
> +    };

I prefer a merged `argv` list of strings to `executable` and `args`. My nitpick is that `executable` implies introspection of the service package when in practice we often wrap packages within scripts.

Using scripts is unavoidable (as the example shows) because often we need to initialize state in a way that doesn't offload or make assumptions on particular service managers.

I think the `argv` interface is better because it encourages command-line chaining (see [execline](https://skarnet.org/software/execline/grammar.html)) which would be adding functionality by prepending to argv rather than wrapping with scripts. In this model scripts can still be used, but now they end with `exec $@`, and the possibility exists to modify `argv` in pure Nix.
