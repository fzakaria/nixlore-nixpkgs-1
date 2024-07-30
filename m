From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 16:45:15 +0000
Message-ID: <331017.rc1697275168@nixpkgs.nixlore.dev>
In-Reply-To: <331017.patch.bb429ba52d3b@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.patch.bb429ba52d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1697275168
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -1,18 +1,13 @@
> [...]
> +# To please the nixpkgs CI check for nixf-tidy, we must not have unused
> +# definitions here. mkRenamed is thus commented out until it is needed again.
> +#
> +# let
> +#   mkRenamed =
> +#     oldName: newName: newPkg:
> +#     final.lib.warn "cudaPackages.${oldName} is deprecated, use ${newName} instead" newPkg;
> +# in

Ah, here we go: https://github.com/NixOS/nixpkgs/issues/331085
