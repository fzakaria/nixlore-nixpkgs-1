From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mutmut: 2.2.0 -> 3.2.0
Date: Mon, 11 Nov 2024 00:47:35 +0000
Message-ID: <350120.rc1835837240@nixpkgs.nixlore.dev>
In-Reply-To: <350120.rc1835830316@nixpkgs.nixlore.dev>
References: <350120@nixpkgs.nixlore.dev> <350120.rc1835830316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350120#discussion_r1835837240
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
> @@ -1,39 +1,47 @@
> [...]
> -  disabled = pythonOlder "3.7";
> +  disabled = python3Packages.pythonOlder "3.7";
>  
>    doCheck = false;
>  
> -  propagatedBuildInputs = [ click glob2 parso pony junit-xml ];
> -
> -  passthru.tests.version = testers.testVersion { package = self; };

Mutmut doesn't support `--version`:

```
building '/nix/store/q3rx8k67qq0vdb71f75dxyxwai24rl99-mutmut-3.2.0-test-version.drv'...
mutmut --version returned a non-zero exit code.
Usage: mutmut [OPTIONS] COMMAND [ARGS]...
Try 'mutmut --help' for help.

Error: No such option: --version
error: builder for '/nix/store/q3rx8k67qq0vdb71f75dxyxwai24rl99-mutmut-3.2.0-test-version.drv' failed with exit code 1;
       last 5 log lines:
       > mutmut --version returned a non-zero exit code.
       > Usage: mutmut [OPTIONS] COMMAND [ARGS]...
       > Try 'mutmut --help' for help.
       >
       > Error: No such option: --version
       For full logs, run 'nix log /nix/store/q3rx8k67qq0vdb71f75dxyxwai24rl99-mutmut-3.2.0-test-version.drv'.
```

Or did I misunderstand?
