From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 28 May 2024 09:58:22 +0000
Message-ID: <305509.rc1616944615@nixpkgs.nixlore.dev>
In-Reply-To: <305509.rc1599736059@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.rc1599736059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1616944615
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

I agree with you but I don’t know ho to do this better? What is your solution to this?

When a custom dependency is needed, it should be passed just like this in `all-packages.nix`. This is how it is done for any derivation that needs different inputs. The derivation itself just uses whatever it transparently gets handed to. Of course here is more inline code due the patching, but there are also other packages doing it like this.

Patching an transparently passed dependency within the derivation (as initially proposed) is not a good solution (see my previous comment).

We could add a new non-existing input to the package with a default value (e.g. `shaderc-patched`). This way it is in pcsx2 package file and it could still be overridden by users. However if a new derivation is added named the same it will break. Further this breaks with the convention of how it is done with every other derivation.

So overall this seems to be the cleanest and best approach to me but I would be happy about suggestions.
