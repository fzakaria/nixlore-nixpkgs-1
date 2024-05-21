From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Tue, 21 May 2024 18:44:34 +0000
Message-ID: <312884.rc1608805476@nixpkgs.nixlore.dev>
In-Reply-To: <312884.r2069387495@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.r2069387495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1608805476
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cargoSetupHook
> +    maturinBuildHook
> +    bindgenHook
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  pythonImportsCheck = [ pname ];

I was initially quite confused by this: is `pname` some package I didn't know of?
For clarity's sake, just specify the package name explicitly.

```suggestion
  pythonImportsCheck = [ "deltalake" ];
```
