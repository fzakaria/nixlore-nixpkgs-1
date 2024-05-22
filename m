From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Wed, 22 May 2024 13:12:40 +0000
Message-ID: <312884.rc1609929175@nixpkgs.nixlore.dev>
In-Reply-To: <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1609929175
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  pythonImportsCheck = [ "connectorx" ];
> +
> +  meta = {
> +    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
> +    homepage = "https://sfu-db.github.io/connector-x";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
```
We don't need to set `meta.platforms` since it is set by `buildPythonPackage`.
https://github.com/NixOS/nixpkgs/blob/4894e34d25de63119c682b8aeffca82860a36896/pkgs/development/interpreters/python/mk-python-derivation.nix#L333-L337
