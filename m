From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aiogithubapi: 23.11.0 -> 24.6.0
Date: Thu, 27 Jun 2024 11:48:39 +0000
Message-ID: <322850.rc1656989152@nixpkgs.nixlore.dev>
In-Reply-To: <322850.patch.73b4e6dcbbf4@nixpkgs.nixlore.dev>
References: <322850@nixpkgs.nixlore.dev> <322850.patch.73b4e6dcbbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322850#discussion_r1656989152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogithubapi/default.nix b/pkgs/development/python-modules/aiogithubapi/default.nix
> @@ -33,24 +33,25 @@ buildPythonPackage rec {
>      # Upstream is releasing with the help of a CI to PyPI, GitHub releases
>      # are not in their focus
>      substituteInPlace pyproject.toml \
> -      --replace 'version = "0"' 'version = "${version}"' \
> -      --replace 'backoff = "^1.10.0"' 'backoff = "*"' \
> -      --replace 'sigstore = "<2"' 'sigstore = "*"'
> +      --replace 'version = "0"' 'version = "${version}"'

```suggestion
      --replace-fail 'version = "0"' 'version = "${version}"'
```
