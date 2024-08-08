From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-navigator: migrate from python3Packages; modernize
Date: Thu, 08 Aug 2024 00:30:17 +0000
Message-ID: <333097.rc1708216149@nixpkgs.nixlore.dev>
In-Reply-To: <333097.patch.64646ebabe41@nixpkgs.nixlore.dev>
References: <333097@nixpkgs.nixlore.dev> <333097.patch.64646ebabe41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333097#discussion_r1708216149
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
> @@ -1,23 +1,21 @@
> [...]
> -
> -buildPythonPackage rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "ansible-navigator";
>    version = "24.7.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
  disabled = python3Packages.pythonOlder "3.10";
```
reported by ofborg
