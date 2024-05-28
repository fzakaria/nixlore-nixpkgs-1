From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 28 May 2024 19:56:09 +0000
Message-ID: <305509.rc1617823307@nixpkgs.nixlore.dev>
In-Reply-To: <305509.rc1599736059@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.rc1599736059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1617823307
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2755,7 +2755,21 @@ with pkgs;
> [...]
> +            "CHANGES"
> +            "CMakeLists.txt"
> +            "libshaderc/CMakeLists.txt"
> +          ];
> +        })
> +      ];
> +    });
> +  };

Yes, but the problem is that the possibility of overriding `shaderc` is either lost or it does unexpected stuff with your own supplied `shaderc` package.

Initially (in this PR) the derivation got `shaderc` passed via an argument and patched it within the derivation. By doing so `shaderc` was theoretically overridable. It would however mess with the package supplied by the user and could fail in a patch conflict. Thus rendering this a bad solution because it does things where they should not be done leading to unexpected behavior.

In the duckstation PR `shaderc` is not passed as an argument (only indirectly via `callPackage`). So it is not overridable as usually, which is not great either.

The current solution makes the derivation behave as it should, without any unexpected behavior or caveats. Only problem is the patch that could easily be overlooked. So I suggest to fix this exact problem by simply putting a comment besides the `shaderc` argument that reminds about this fact.
