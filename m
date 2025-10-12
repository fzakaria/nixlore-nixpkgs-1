From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Sun, 12 Oct 2025 18:12:32 +0000
Message-ID: <384207.rc2424737972@nixpkgs.nixlore.dev>
In-Reply-To: <384207.rc2424597159@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.rc2424597159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2424737972
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -198,14 +198,14 @@ let
> [...]
> -      --setenv PRIVATE_USERS="$PRIVATE_USERS" \
> -      --setenv HOST_BRIDGE="$HOST_BRIDGE" \
> -      --setenv HOST_ADDRESS="$HOST_ADDRESS" \
> -      --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
> -      --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
> -      --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
> -      --setenv HOST_PORT="$HOST_PORT" \
> +      --setenv PRIVATE_NETWORK="''${PRIVATE_NETWORK-}" \

They escape `$` which otherwise causes the variable to be parsed as a nix string interpolation instead of being passed to bash. So it's load-bearing here.
It wasn't there before because the `{}` weren't there.
