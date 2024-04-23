From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Tue, 23 Apr 2024 16:24:49 +0000
Message-ID: <306307.rc1576545319@nixpkgs.nixlore.dev>
In-Reply-To: <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1576545319
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -57,12 +57,15 @@
> [...]
>    testVersion =
>      { package,
> -      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
> +      parameter ? "--version",
> +      executable ? package.meta.mainProgram or package.pname or package.name,
> +      command ? "${executable} ${parameter}",
>        version ? package.version,
> +      allowFailure ? false,

If it's an unexpected kind of failure, it's better to stop immediately. For instance, the program might crash, but also print its version in the crash report. By checking for a specific status, we have a chance to catch that scenario.

```suggestion
      exitStatus ? 0,
```
