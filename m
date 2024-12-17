From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1
Date: Tue, 17 Dec 2024 15:43:02 +0000
Message-ID: <365723.rc1888735607@nixpkgs.nixlore.dev>
In-Reply-To: <365723.patch.614ae046958a@nixpkgs.nixlore.dev>
References: <365723@nixpkgs.nixlore.dev> <365723.patch.614ae046958a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365723#discussion_r1888735607
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  python = python3.withPackages (
> +    ps: with ps; [
> +      capstone
> +      colorama
> +      flake8
> +      fusepy
> +      pkgs.keystone

I'm not a expert, but there is a little bit weird, which you are trying to contains a cpp pkgs in python.

I have a couple of guesses about this illogical operation:
1. You mistook [python package keystone](https://pypi.org/project/keystone/) into pkgs.keystone, for this guess, we could prove the hypothesis via open [requirement](https://github.com/bkerler/mtkclient/blob/main/requirements.txt). You might want to use [keystone-engine](https://search.nixos.org/packages?channel=24.11&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22python312Packages%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=keystone) or [python-keystoneclient](https://search.nixos.org/packages?channel=24.11&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22python312Packages%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=keystone) to fix it.
3. ~~You actually want to contains pkgs.keystone in your project~~
