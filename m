From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Fri, 15 Nov 2024 22:31:45 +0000
Message-ID: <354555.rc1844608020@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844608020
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    (fetchzip {
> +      url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
> +      sha256 = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
> +      stripRoot = false;
> +    }).overrideAttrs
> +      (old: {
> +        nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
> +      });

```suggestion
      nativeBuildInputs = [ unrar ];
    };
```
https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchzip-examples
