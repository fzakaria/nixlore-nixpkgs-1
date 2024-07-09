From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-base: add git & rsync
Date: Tue, 09 Jul 2024 19:32:32 +0000
Message-ID: <325511.rc1671056862@nixpkgs.nixlore.dev>
In-Reply-To: <325511.patch.e9a119ead427@nixpkgs.nixlore.dev>
References: <325511@nixpkgs.nixlore.dev> <325511.patch.e9a119ead427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325511#discussion_r1671056862
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -46,5 +46,11 @@ with lib;
>      done
>    '';
>  
> +  environment.defaultPackages = with pkgs; [
> +    # Include some version control tools.
> +    git
> +    rsync
> +  ];

LGTM, but one nit:

```suggestion
  # Include some version control tools.
  environment.defaultPackages = with pkgs; [
    rsync
  ];
  programs.git.enable = lib.mkDefault true;
```

This way, the git package that is installed can be configured, and setting `programs.git.package` won't result in two `git`s being in `defaultPackages`.
