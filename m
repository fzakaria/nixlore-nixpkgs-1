From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 28 May 2024 20:48:22 +0000
Message-ID: <305509.rc1617875207@nixpkgs.nixlore.dev>
In-Reply-To: <305509.rc1599736059@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.rc1599736059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1617875207
X-GitHub-Login: AndersonTorres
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

My rationale for duckstation was that the Duckstation developers are treating shaderc as a vendored dependency.
The difference is that they are not providing the whole Git subproject themselves, but a patch.

Then we should basically create a new package, `shaderc-specifically-patched-for-duckstation`.
But since this package is not meant to be useful outside duckstation, it is not exposed to top-level.
