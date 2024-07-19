From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Fri, 19 Jul 2024 18:04:08 +0000
Message-ID: <324894.rc1684755605@nixpkgs.nixlore.dev>
In-Reply-To: <324894.rc1680668305@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.rc1680668305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1684755605
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undetected-chromedriver/package.nix b/pkgs/by-name/un/undetected-chromedriver/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "undetected-chromedriver";
> +
> +  nativeBuildInputs = old.nativeBuildInputs ++ [
> +    (python3.withPackages (ps: [ ps.undetected-chromedriver ]))
> +  ];
> +
> +  postPatch = ''
> +    export HOME=$(mktemp -d)

Right, with the build from the source this idea is indeed better. Before your changes, the `${chromedriver}/bin/chromedriver` file was a shell wrapper around a built binary, which required to hack around the dependencies. Seemed like overriding the build process was easier in this respect.
