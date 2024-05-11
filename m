From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.setuptools-gettext: 0.1.11 -> 0.1.14, enable with python312
Date: Sat, 11 May 2024 23:23:40 +0000
Message-ID: <310942.rc1597520810@nixpkgs.nixlore.dev>
In-Reply-To: <310942.patch.cce575cf6b38@nixpkgs.nixlore.dev>
References: <310942@nixpkgs.nixlore.dev> <310942.patch.cce575cf6b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310942#discussion_r1597520810
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-gettext/default.nix b/pkgs/development/python-modules/setuptools-gettext/default.nix
> @@ -12,17 +11,16 @@
> [...]
>    pname = "setuptools-gettext";
> -  version = "0.1.11";
> +  version = "0.1.14";
>    pyproject = true;
>  
> -  # >=3.12 doesn't work because the package depends on `distutils`
> -  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
> +  disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/breezy-team/setuptools-gettext/blob/0e9965aa50eeacd104f08124527b69e827048da6/pyproject.toml#L24
