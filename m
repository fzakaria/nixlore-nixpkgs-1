From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 17:50:24 +0000
Message-ID: <261139.rc1438913313@nixpkgs.nixlore.dev>
In-Reply-To: <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438913313
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -1,62 +1,123 @@
> [...]
> +      startupWMClass = "Bruno";
> +    })
>    ];
>  
> -  runtimeDependencies = [ (lib.getLib systemd) ];
> +  postPatch = ''
> +    substituteInPlace scripts/build-electron.sh \
> +      --replace 'if [ "$1" == "snap" ]; then' 'exit 0; echo foi; if [ "$1" == "snap" ]; then'

This `echo foi` should probably be removed.
