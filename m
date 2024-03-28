From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 15:35:40 +0000
Message-ID: <299780.rc1543184273@nixpkgs.nixlore.dev>
In-Reply-To: <299780.patch.ae5eab1bf17d@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.patch.ae5eab1bf17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543184273
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      patched = patchBinwrap [ elmi-to-json ] nodePkgs.elm-verify-examples // {
> +        meta = with lib; nodePkgs.elm-verify-examples.meta // {
> +          description = "Verify examples in your docs";
> +          homepage = "https://github.com/stoeffel/elm-verify-examples";
> +          license = licenses.bsd3;
> +          maintainers = [ maintainers.turbomack ];
> +        };
> +      };

this package is currently broken because elmi-to-json is broken due to its dependencies being marked as broken. I think we will probably end up removing elmi-to-json and elm-verify-examples.
