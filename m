From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: Avoid double escaping of path
Date: Thu, 19 Dec 2024 20:56:10 +0000
Message-ID: <365941.rc1893130523@nixpkgs.nixlore.dev>
In-Reply-To: <365941.patch.49dc2357b838@nixpkgs.nixlore.dev>
References: <365941@nixpkgs.nixlore.dev> <365941.patch.49dc2357b838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365941#discussion_r1893130523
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

```suggestion
          ${toShellVars { inherit defaultDepsFile; }}
          depsFile=$(realpath "''${1:-$defaultDepsFile}")
```
