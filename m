From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Thu, 02 May 2024 12:57:58 +0000
Message-ID: <306307.rc1587594927@nixpkgs.nixlore.dev>
In-Reply-To: <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1587594927
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -57,12 +57,20 @@
> [...]
>      { package,
> -      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
> +      parameter ? "--version",
> +      executable ? package.meta.mainProgram or package.pname or package.name,
> +      command ? "${executable} ${parameter}",
>        version ? package.version,
> +      exitCode ? 0,
>      }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''

We can check that `command` is not set at the same time as `executable` and/or `parameter`, rather than silently ignore the latters when the `command` is set:
```suggestion
    }@args:
    if args ? command && (args ? executable || args ? parameter) then
      throw "testers.testVersion's `command` is incompatible with `executable` and `parameter`"
    else
      runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
```
