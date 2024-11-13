From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Wed, 13 Nov 2024 09:12:05 +0000
Message-ID: <325566.rc1839800014@nixpkgs.nixlore.dev>
In-Reply-To: <325566.patch.963a14beaf32@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev> <325566.patch.963a14beaf32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#discussion_r1839800014
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
> @@ -1,43 +1,83 @@
> [...]
> +    # as of mydumper v0.16.5-1, mydumper extracted its docs into a submodule
> +    fetchSubmodules = true;
>    };
>  
>    outputs = [ "out" "doc" "man" ];
>  
> -  nativeBuildInputs = [ cmake pkg-config sphinx ];
> +  nativeBuildInputs = [ cmake pkg-config sphinx python3Packages.furo ];

for whoever tries to understand this in the future: furo & sphinx are required to build the docs https://github.com/mydumper/mydumper_docs/blob/71762e7fa230ad7f80cf7a2f3cbe7e30d3bf9853/_build/conf.py.in#L94
