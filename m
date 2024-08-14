From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Wed, 14 Aug 2024 21:21:25 +0000
Message-ID: <325901.rc1717567695@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2239219928@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2239219928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1717567695
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35798,13 +35798,15 @@ with pkgs;
> [...]
>    beancount = with python3.pkgs; toPythonApplication beancount;
>  
>    beancount-black = with python3.pkgs; toPythonApplication beancount-black;
>  
>    beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
>  
> -  bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
> +  beanprice = with python3.pkgs; toPythonApplication beanprice;

Optionally:

1. Create a file `pkgs/by-name/be/beanprice/package.nix` with the contents below:

```nix
{ python3Packages }:

with python3Packages; toPythonApplication beanprice
```
(run the formatter, as always)

2. Delete the line above:
```suggestion
```
