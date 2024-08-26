From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 14:40:34 +0000
Message-ID: <337434.rc1731354304@nixpkgs.nixlore.dev>
In-Reply-To: <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1731354304
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    pystac
> +    python-dateutil
> +    requests
> +  ];

```suggestion
  ] ++ pystac.optional-dependencies.validation;
```
https://github.com/stac-utils/pystac-client/blob/b65b325d31019025faa17b32584c81967cbcc9e2/pyproject.toml#L29-L33
