From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages luarocks updater as pyproject package
Date: Sun, 22 Sep 2024 19:09:39 +0000
Message-ID: <343584.rc1770616317@nixpkgs.nixlore.dev>
In-Reply-To: <343584.rc1769663105@nixpkgs.nixlore.dev>
References: <343584@nixpkgs.nixlore.dev> <343584.rc1769663105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343584#discussion_r1770616317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
> @@ -16,52 +12,45 @@ let
> [...]
>  
> -  format = "other";
> +  src = lib.cleanSource ./.;
>  
>    nativeBuildInputs = [
>      makeWrapper
> -    python3Packages.wrapPython
> +    python3Packages.setuptools

Thanks ! You have gotten rid of `makeWrapper`. Was that on purpose ?
