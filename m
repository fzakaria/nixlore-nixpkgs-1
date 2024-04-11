From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: prefer 'install' over 'chmod'
Date: Thu, 11 Apr 2024 07:20:22 +0000
Message-ID: <299581.rc1560539857@nixpkgs.nixlore.dev>
In-Reply-To: <299581.patch.3e2f0bc0b43b@nixpkgs.nixlore.dev>
References: <299581@nixpkgs.nixlore.dev> <299581.patch.3e2f0bc0b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299581#discussion_r1560539857
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -940,20 +936,16 @@ in
> [...]
>          rm -Rf "${stateDir}/tmp/"
>  
> -        mkdir -m 0700 -p "${stateDir}/private"
> -        mkdir -m 0700 -p "${stateDir}/tmp"
> -        mkdir -m 0700 -p "${stateDir}/var"
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/private
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/tmp
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/var

These variables are hardcoded but I still feel better if we escape them all, in case of future changes:
`install -dm 0700 -o "${username}" -g "${username}" "${stateDir}/var"`
