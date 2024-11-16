From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 16:02:56 +0000
Message-ID: <354823.c2480630682@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2480630682
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```suggestion
>   version = "2.1.0";
>   pyproject = true;
> 
> ```
As far as I understand from arxiv repo, they use `setup.py`, there is no
`pyproject.toml` present, should it be still set to true?

> > -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";
>
> You can also just remove this line entirely. It is not that useful.

I couldn't find explanation of the behaviour of `pythonOlder` either through
google or `grep`ing through `nixpkgs`. Therefore wasn't sure if it is `<=` or
`<`.

Just to understand it: Is it not useful because current oldest python version
available on nixpkgs is 3.9? (except `python2`).

> >
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";
>
>    src = fetchFromGitHub {
>      owner = "papis";
>      repo = pname;
>
> ```suggestion
>     repo = "papis";
> ```
Again to understand: is there a reason to avoid using `pname` variable there?

Others have been fixed, thanks a lot for the feedback!
