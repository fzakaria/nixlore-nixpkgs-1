From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 19:28:34 +0000
Message-ID: <287364.rc1503183834@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503111249@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503111249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503183834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +        "Yo peter!"
> +      ];
> +    };
> +    expected = builtins.toFile "expected" ''
> +      Yo peter!
> +    '';
> +  };
> +

I think it's fine because of the 5 existing tests, 3 of them test legacy behavior that was never really intended in the first place :sweat_smile:. Then there's 1 test for the intended legacy attribute and 1 for the new attribute.

I'd like to leave testing other `substitute` arguments to future PRs (probably not by me admittedly).
