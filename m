From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Wed, 13 Nov 2024 01:17:49 +0000
Message-ID: <353392.rc1839160071@nixpkgs.nixlore.dev>
In-Reply-To: <353392.rc1838619715@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.rc1838619715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1839160071
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      owner = "amaranth-lang";
> +      repo = "amaranth";
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-VMgycvxkphdpWIib7aZwh588En145RgYlG2Zfi6nnDo=";
> +    };
> +
> +    postPatch = null;
> +  };

We can't override python packages in python-modules due to PYTHONPATH conflicts.
So please mark it as broken, such as `broken = versionAtLeast amaranth.version "0.5"`.
https://github.com/NixOS/nixpkgs/blob/76612b17c0ce71689921ca12d9ffdc9c23ce40b2/pkgs/development/python-modules/tree-sitter-languages/default.nix#L62

Then we could override the python package set in `pkgs/by-name/cynthion/package.nix`, like this.
https://github.com/NixOS/nixpkgs/blob/76612b17c0ce71689921ca12d9ffdc9c23ce40b2/pkgs/by-name/au/autotools-language-server/package.nix#L8-L16
