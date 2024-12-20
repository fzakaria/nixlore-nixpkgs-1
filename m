From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Fri, 20 Dec 2024 17:45:50 +0000
Message-ID: <341663.rc1894220079@nixpkgs.nixlore.dev>
In-Reply-To: <341663.patch.0240773f490a@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev> <341663.patch.0240773f490a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#discussion_r1894220079
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -15,6 +15,16 @@ let
> [...]
>  
> +      type = mkOption {
> +        example = "amneziawg";
> +        default = "wireguard";
> +        type = types.enum ["wireguard" "amneziawg"];
> +        description = ''
> +          The type of the interface. AmneziaWG is a censor-resistant fork of WireGuard.
> +          You should reboot system to make amneziawg kernel module load if you use it.

```suggestion
          The type of the interface. Currently only "wireguard" and "amneziawg" are 
          supported.
```
