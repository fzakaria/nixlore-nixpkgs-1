From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Fri, 15 Nov 2024 19:53:06 +0000
Message-ID: <332319.rc1844384938@nixpkgs.nixlore.dev>
In-Reply-To: <332319.rc1844350309@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev> <332319.rc1844350309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#discussion_r1844384938
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -20,8 +20,19 @@ let
>      lib.concatStringsSep " "
>        (lib.mapAttrsToList (x: y: "--keep-${x}=${toString y}") cfg.prune.keep);
>  
> +  mkExtraArgs = cfg:
> +    # Create BASH arrays of extra args
> +    lib.concatLines
> +      (lib.mapAttrsToList (name: values: ''
> +        ${name}=(${values})

actually, the options are already coerced with this function
