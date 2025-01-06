From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Mon, 06 Jan 2025 00:46:11 +0000
Message-ID: <331398.rc1903385781@nixpkgs.nixlore.dev>
In-Reply-To: <331398.rc1903378702@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.rc1903378702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1903385781
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -1,222 +1,260 @@
> [...]
> +      };
> +    };
> +in
> +fnOrAttrs:
> +stdenvNoCC.mkDerivation (
> +  finalAttrs:
> +  let
> +    args = if lib.isFunction fnOrAttrs then fnOrAttrs (args // finalAttrs) else fnOrAttrs;


For added context, at the time of this PR `args` was much closer to the finalAttrs, with only `nugetDeps` being removed. Now there's a few more differences: https://github.com/NixOS/nixpkgs/blob/5a58822a184375fbca4df768705fd5349916a5f5/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L214-L229

As per https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1699277302, the "correct" approach would probably be to add a `overrideDotnetAttrs` function, similar to python's `overridePythonAttrs`.
