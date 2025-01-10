From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oterm: fix runtime error
Date: Fri, 10 Jan 2025 06:53:14 +0000
Message-ID: <371271.rc1909905345@nixpkgs.nixlore.dev>
In-Reply-To: <371271.patch.6a641f9dacfa@nixpkgs.nixlore.dev>
References: <371271@nixpkgs.nixlore.dev> <371271.patch.6a641f9dacfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371271#discussion_r1909905345
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs =
> +    [
> +      terminaltexteffects
> +    ]
> +    ++ (with python3Packages; [
> +      hatchling
> +    ]);

```suggestion
  build-system = [ hatchling ];

  dependencies = [ terminaltexteffects ];
```
