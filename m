From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Mon, 21 Apr 2025 19:40:41 +0000
Message-ID: <400381.rc2052909122@nixpkgs.nixlore.dev>
In-Reply-To: <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev> <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#discussion_r2052909122
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -353,8 +384,17 @@ in
>          '';
>        };
>  
> -    };
> +      nixpkgs.enable = mkOption {
> +        type = types.bool;
> +        default = true;

```suggestion
        default = false;
```
I'm not sure this should be enabled by default. Does every NixOS user need the Nixpkgs documentation? I think it's best to leave this off by default (`mkEnableOption`) and add a note on the Contribution Guide or the Nixpkgs documentation about the existence of this option.
