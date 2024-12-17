From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: Avoid double escaping of path
Date: Tue, 17 Dec 2024 23:09:51 +0000
Message-ID: <365941.rc1889356223@nixpkgs.nixlore.dev>
In-Reply-To: <365941.rc1888974333@nixpkgs.nixlore.dev>
References: <365941@nixpkgs.nixlore.dev> <365941.rc1888974333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365941#discussion_r1889356223
X-GitHub-Login: corngood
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

> No, the original code broke when $1 had spaces in it. The new code does not.

The old code broke when `defaultDepsFile` had spaces, right?  I still think the new code will break if $1 has spaces:

```
$1="a b"
realpath ${1:-default}
realpath a b
```

Which will give realpath two args.
