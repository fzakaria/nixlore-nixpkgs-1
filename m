From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.uproot: 5.3.2 -> 5.3.6, python311Packages.coffea: 2024.4.1 -> 2024.5.0
Date: Tue, 14 May 2024 16:01:34 +0000
Message-ID: <307316.rc1600295418@nixpkgs.nixlore.dev>
In-Reply-To: <307316.patch.573ea0e25486@nixpkgs.nixlore.dev>
References: <307316@nixpkgs.nixlore.dev> <307316.patch.573ea0e25486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307316#discussion_r1600295418
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
> @@ -41,20 +41,15 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [
> +  build-system = [
>      hatchling
>      hatch-vcs
>    ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [

```suggestion
  dependencies = [
    requests
    aiohttp
```
I guess they are propagated by others, but please add them explicitly.
https://github.com/CoffeaTeam/coffea/blob/5e94b870494ec10e7344fe99de166e4cd02e8376/pyproject.toml#L62-L63
