From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cot: mark as broken on Python 3.12 or superior
Date: Sun, 14 Jul 2024 16:21:46 +0000
Message-ID: <326930.rc1677164863@nixpkgs.nixlore.dev>
In-Reply-To: <326930.rc1677126273@nixpkgs.nixlore.dev>
References: <326930@nixpkgs.nixlore.dev> <326930.rc1677126273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326930#discussion_r1677164863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -85,5 +85,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/glennmatthews/cot";
>      license = licenses.mit;
>      maintainers = with maintainers; [ evanjs ];
> +    broken = !pythonOlder "3.12"; # Does not build

it is used here https://github.com/NixOS/nixpkgs/blob/b361c1b6a2edfe68a31aae39243a451a68f71716/nixos/modules/virtualisation/virtualbox-image.nix#L114

```suggestion
    broken = pythonAtLeast "3.12"; # not compatible because uses removed python packages and functions
```
