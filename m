From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Thu, 01 Jan 2026 15:36:22 +0000
Message-ID: <421911.rc2656437388@nixpkgs.nixlore.dev>
In-Reply-To: <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev> <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#discussion_r2656437388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
> @@ -8,35 +8,41 @@
> [...]
> -    make -C i18n
> -    make -C linux
> +    tox -e mo-generate
> +    tox -e linux-generate
>    '';
>  
> +  # Needed otherwise hatchling complains that the license has both file and text even though it doesn't
> +  postPatch = "sed -i '/license = {text =/d' pyproject.toml";

```suggestion
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'license = {text = "GPL-2.0-or-later"}' ""
  '';
```
