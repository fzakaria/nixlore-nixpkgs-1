From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: Avoid double escaping of path
Date: Tue, 17 Dec 2024 18:03:13 +0000
Message-ID: <365941.rc1888984377@nixpkgs.nixlore.dev>
In-Reply-To: <365941.rc1888974333@nixpkgs.nixlore.dev>
References: <365941@nixpkgs.nixlore.dev> <365941.rc1888974333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365941#discussion_r1888984377
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -90,7 +90,7 @@ attrs
>  
>            # this needs to be before TMPDIR is changed, so the output isn't deleted
>            # if it uses mktemp
> -          depsFile=$(realpath "''${1:-${lib.escapeShellArg defaultDepsFile}}")
> +          depsFile=$(realpath ''${1:-${lib.escapeShellArg defaultDepsFile}})

Ah, you're right. Based on the error reported, I had assumed `escapeShellArg` may add its own quotes. But it does not:
```
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> pkgs.lib.escapeShellArg "foo"
"foo"

```
If we can't just access the variable by passing it to stdenv, perhaps we should use [`escapeShellArgs`](https://noogle.dev/f/lib/escapeShellArgs), [`toShellVar`](https://noogle.dev/f/lib/toShellVar), or [`toShellVars`](https://noogle.dev/f/lib/toShellVars)?

Defining all required vars at the top of the script using `toShellVars` would be my preference.
