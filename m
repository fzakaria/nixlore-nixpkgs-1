From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbset: 0.6 -> 0.8
Date: Sat, 21 Jun 2025 09:30:38 +0000
Message-ID: <414386.rc2159989495@nixpkgs.nixlore.dev>
In-Reply-To: <414386.patch.8e1af5540507@nixpkgs.nixlore.dev>
References: <414386@nixpkgs.nixlore.dev> <414386.patch.8e1af5540507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414386#discussion_r2159989495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkbset/package.nix b/pkgs/by-name/xk/xkbset/package.nix
> @@ -1,29 +1,31 @@
> [...]
> +    owner = "stephenmontgomerysmith";
> +    repo = "xkbset";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-N2kD4XeBV09tzdBlHW/Y5ZK3xdr3aiszFtR6bvfTRvU=";
>    };
>  
> +  postPatch = ''
> +    sed "s:^X11PREFIX=.*:X11PREFIX=$out:" -i Makefile

Can you switch to `substituteInPlace --replace-fail` please?
