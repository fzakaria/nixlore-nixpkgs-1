From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stumpwm broken since SBCL 2.4.6 -> 2.4.7
Date: Wed, 21 Aug 2024 01:26:34 +0000
Message-ID: <336025.c2300038607@nixpkgs.nixlore.dev>
In-Reply-To: <336025@nixpkgs.nixlore.dev>
References: <336025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336025#issuecomment-2300038607
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could pin it to 2.4.6 while waiting for upstream fix - What do you think @hraban ?
> 
> Patch:
> 
> ```
> diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
> index fa6844e672f5..8f55fa75f876 100644
> --- a/nixos/modules/services/x11/window-managers/stumpwm.nix
> +++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
> @@ -15,10 +15,10 @@ in
>      services.xserver.windowManager.session = singleton {
>        name = "stumpwm";
>        start = ''
> -        ${pkgs.sbclPackages.stumpwm}/bin/stumpwm &
> +        ${pkgs.sbcl_2_4_6.pkgs.stumpwm}/bin/stumpwm &
>          waitPID=$!
>        '';
>      };
> -    environment.systemPackages = [ pkgs.sbclPackages.stumpwm ];
> +    environment.systemPackages = [ pkgs.sbcl_2_4_6.pkgs.stumpwm ];
>    };
>  }
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index c6d1116db509..d7585af34488 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -33642,9 +33642,9 @@ with pkgs;
>  
>    stumpish = callPackage ../applications/window-managers/stumpish { };
>  
> -  stumpwm = sbclPackages.stumpwm;
> +  stumpwm = sbcl_2_4_6.pkgs.stumpwm;
>  
> -  stumpwm-unwrapped = sbclPackages.stumpwm-unwrapped;
> +  stumpwm-unwrapped = sbcl_2_4_6.pkgs.stumpwm-unwrapped;
>  
>    sublime = callPackage ../applications/editors/sublime/2 { };
>  
> ```

totally in favor of pinning stumpwm to sbcl 2.4.6. 👍

Or did you mean all of sbcl, nixpkgs wide?
