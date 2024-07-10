From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 11:14:15 +0000
Message-ID: <320189.rc1672086423@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1671997582@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1671997582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672086423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    scipy
> +    semver
> +    setuptools
> +    reprint
> +    verilogae
> +  ];
> +
> +  nativeBuildInputs = [ pytest ];

Looks like a direct dependency on pytest, that's a shame. Keeping it in `nativeBuildInputs` is fine I guess. But please file an issue upstream to separate those dependencies and reference it.

https://gitlab.com/dmt-development/dmt-core/-/blob/main/setup.py?ref_type=heads#L57
