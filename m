From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Wed, 17 Jul 2024 08:41:27 +0000
Message-ID: <324894.rc1680668305@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.6f69acaa23bf@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.6f69acaa23bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1680668305
X-GitHub-Login: K900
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

Not a big fan of this entire thing, it's probably a better idea to just copy + patch the executable.
