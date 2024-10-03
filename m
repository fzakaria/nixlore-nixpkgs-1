From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Fix shellcheck issues
Date: Thu, 03 Oct 2024 10:32:58 +0000
Message-ID: <346131.rc1785997779@nixpkgs.nixlore.dev>
In-Reply-To: <346131.patch.cc28f2bef5bf@nixpkgs.nixlore.dev>
References: <346131@nixpkgs.nixlore.dev> <346131.patch.cc28f2bef5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346131#discussion_r1785997779
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -109,44 +109,46 @@ let
> [...]
>  
>        if [ -n "$HOST_BRIDGE" ]; then
> -        extraFlags+=" --network-bridge=$HOST_BRIDGE"
> +        extraFlags+=("--network-bridge=$HOST_BRIDGE")
>        fi
>  
> -      extraFlags+=" ${concatStringsSep " " (mapAttrsToList nspawnExtraVethArgs cfg.extraVeths)}"
> +      ${concatStringsSep "\n" (mapAttrsToList (name: cfg: "extraFlags+=(${nspawnExtraVethArgs name cfg})") cfg.extraVeths)}

`lib.escapeShellArgs` here?
