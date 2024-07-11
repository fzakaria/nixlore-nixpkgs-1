From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Thu, 11 Jul 2024 03:57:33 +0000
Message-ID: <326020.rc1673366850@nixpkgs.nixlore.dev>
In-Reply-To: <326020.patch.7162e2283f45@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev> <326020.patch.7162e2283f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#discussion_r1673366850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -386,5 +387,12 @@ in
> [...]
>        );
>      };
> +
> +    # Enable git if flake support is enabled
> +    programs.git = mkIf (builtins.match ".*flakes.*" cfg.extraOptions != null) ({
> +      enable = mkOverride 1400 true; # mkOptionDefault is 1500, mkDefault is 1000
> +    } // mkIf (options.programs.git.enable.highestPrio == 1400) {
> +      package = "gitMinimal";

```suggestion
      package = pkgs.gitMinimal;
```
