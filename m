From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icloudpd: 1.24.0 -> 1.24.3
Date: Tue, 05 Nov 2024 16:34:21 +0000
Message-ID: <353782.rc1829668955@nixpkgs.nixlore.dev>
In-Reply-To: <353782.patch.c803ed5996fb@nixpkgs.nixlore.dev>
References: <353782@nixpkgs.nixlore.dev> <353782.patch.c803ed5996fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353782#discussion_r1829668955
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
> @@ -74,6 +74,9 @@ python3Packages.buildPythonApplication rec {
>      substituteInPlace pyproject.toml \
>        --replace "setuptools==69.0.2" "setuptools" \
>        --replace "wheel==0.42.0" "wheel"
> +
> +    substituteInPlace src/foundation/__init__.py \
> +      --replace "0.0.1" "${version}"

```suggestion
      --replace-fail "0.0.1" "${version}"
```
