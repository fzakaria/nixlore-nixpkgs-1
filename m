From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Sun, 12 Oct 2025 18:11:12 +0000
Message-ID: <384207.rc2424735005@nixpkgs.nixlore.dev>
In-Reply-To: <384207.rc2424597159@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.rc2424597159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2424735005
X-GitHub-Login: h7x4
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

This is how you escape `$` in double quoted strings in nix, so that `PRIVATE_NETWORK` is not interpreted as a nix variable but as a bash variable.

The rendered string would look like `--setenv PRIVATE_NETWORK="${PRIVATE_NETWORK-}" \`
