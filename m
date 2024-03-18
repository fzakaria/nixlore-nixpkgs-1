From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pydmd: 0.4.0post2302 -> 1.0.0
Date: Mon, 18 Mar 2024 13:56:38 +0000
Message-ID: <294056.rc1528615464@nixpkgs.nixlore.dev>
In-Reply-To: <294056.patch.c50ca6e59cef@nixpkgs.nixlore.dev>
References: <294056@nixpkgs.nixlore.dev> <294056.patch.c50ca6e59cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294056#discussion_r1528615464
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
> @@ -6,53 +6,59 @@
> [...]
> -  };
> +    src = fetchFromGitHub {
> +      owner = "PyDMD";
> +      repo = "PyDMD";
> +      rev = "refs/tags/v${version}";
> +      hash = "sha256-vprvq3sl/eNtu4cqg0A4XV96dzUt0nOtPmfwEv0h+PI=";
> +    };
> +

```suggestion

    build-system = [
      setuptools
    ];
```
add `setuptools` to `build-system`.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
