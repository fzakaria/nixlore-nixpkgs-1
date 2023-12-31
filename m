From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 18:33:11 +0000
Message-ID: <261139.rc1438917291@nixpkgs.nixlore.dev>
In-Reply-To: <261139.rc1438913313@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.rc1438913313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438917291
X-GitHub-Login: lucasew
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

I love code review lol
