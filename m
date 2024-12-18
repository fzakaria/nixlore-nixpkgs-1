From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: Avoid double escaping of path
Date: Wed, 18 Dec 2024 08:08:42 +0000
Message-ID: <365941.rc1889791359@nixpkgs.nixlore.dev>
In-Reply-To: <365941.rc1888974333@nixpkgs.nixlore.dev>
References: <365941@nixpkgs.nixlore.dev> <365941.rc1888974333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365941#discussion_r1889791359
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

> maybe it would be enough to remove lib.escapeShellArg instead?

I believe we still need to escape other non-space chars.

Let's just make this a two step process:
- assign `toShellVars { inherit defaultDepsFile; }`
- dereference `"''${1:-$defaultDepsFile}")`
