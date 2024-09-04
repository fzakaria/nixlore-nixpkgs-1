From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Wed, 04 Sep 2024 18:16:59 +0000
Message-ID: <338610.rc1744232863@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1740207703@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1740207703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1744232863
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    })
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/share/{applications,icons}
> +
> +    # "Patch" game and extract icon
> +    tmpdir=$(mktemp -d)

Trying to put a static path intsead of `mktemp` (E.G. `BalatroExtracted`) results in a non-working game. That probably has to do with the re-zipping process which results in a wrong directory structure, resulting in love not being able to find the game.

EDIT: is this edit strictly needed? If so I will dig deeper into this, otherwise I will leave it as is.
