From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 09:15:43 +0000
Message-ID: <368110.rc1898385155@nixpkgs.nixlore.dev>
In-Reply-To: <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898385155
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -7,6 +7,7 @@
>    pyasn1,
>    cryptography,
>    pytestCheckHook,
> +  standard-imghdr,

I first started looking at other usages "python-deadlib" in nixpkgs, given it has a lot of modules,  but so far this is first such usage.

after reading https://peps.python.org/pep-0594/#deprecated-modules

it looks like imghdr is old and should not be used

so options ( in no particular order )

- port pgpy to use [filetype](https://pypi.org/project/filetype/), [puremagic](https://pypi.org/project/puremagic/), [python-magic](https://pypi.org/project/python-magic/)
- mark pgpy as broken on python 3.13
- add imghdr ( as in this PR)

I am not maintainer of pgpy, nor direct or indirect consumer og pgpy so I don't have any say in what should be done here
