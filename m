From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: Avoid double escaping of path
Date: Wed, 18 Dec 2024 02:45:12 +0000
Message-ID: <365941.rc1889530854@nixpkgs.nixlore.dev>
In-Reply-To: <365941.rc1888974333@nixpkgs.nixlore.dev>
References: <365941@nixpkgs.nixlore.dev> <365941.rc1888974333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365941#discussion_r1889530854
X-GitHub-Login: l0b0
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

> > No, the original code broke when $1 had spaces in it. The new code does not.
> 
> The old code broke when `defaultDepsFile` had spaces, right? I still think the new code will break if $1 has spaces:
> 
> ```
> $1="a b"
> realpath ${1:-default}
> realpath a b
> ```
> 
> Which will give realpath two args.

Sorry, my bad. I had swapped `$1` and `defaultDepsFile` in my head. We do need to quote the variable dereference; maybe it would be enough to remove `lib.escapeShellArg` instead?
