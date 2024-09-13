From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Fri, 13 Sep 2024 20:55:47 +0000
Message-ID: <341663.rc1759508507@nixpkgs.nixlore.dev>
In-Reply-To: <341663.patch.1ce7180d6017@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev> <341663.patch.1ce7180d6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#discussion_r1759508507
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -11,6 +11,16 @@ let
> [...]
> +        default = "wireguard";
> +        type = types.enum ["wireguard" "amneziawg"];
> +        description = ''
> +          The type of the interface. AmneziaWG is a censor-resistant fork of WireGuard.
> +          You should reboot system to make amneziawg kernel module load if you use it.
> +        '';
> +      };
> +

It seems it would be required to add support for AmneziaWG specific parameters: `Jc`, `Jmin`, `Jmax`, `S1`, `S2`, `H1`, `H2`, `H3`, `H4`.
