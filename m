From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Sat, 21 Dec 2024 13:40:09 +0000
Message-ID: <365343.rc1894630663@nixpkgs.nixlore.dev>
In-Reply-To: <365343.patch.1186e7e8ddbc@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev> <365343.patch.1186e7e8ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#discussion_r1894630663
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -1,41 +1,48 @@
> [...]
>    format = "setuptools";
>  
> -  src = fetchFromGitLab {
> -    owner = "picos-api";
> -    repo = "picos";
> -    rev = "v${version}";
> -    sha256 = "1k65iq791k5r08gh2kc6iz0xw1wyzqik19j6iam8ip732r7jm607";
> +  disabled = pythonOlder "3.12";

According to the readme it should be compatible with Python 3.4 and older:
> As of release 2.2, PICOS requires Python 3.4 or later.

I think it would be better to disable the failing test.
