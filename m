From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:31:30 +0000
Message-ID: <309586.rc1591181963@nixpkgs.nixlore.dev>
In-Reply-To: <309586.patch.700b90e60964@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.patch.700b90e60964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591181963
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biom-format/default.nix b/pkgs/development/python-modules/biom-format/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "biom-format";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-WRBc+C/UWme7wYogy4gH4KTIdIqU3KmBm2jWzGNxGQg=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cython

```suggestion
    cython
    numpy
```
numpy is required not only at runtime but also at build time.
https://github.com/biocore/biom-format/blob/2.1.15/pyproject.toml
