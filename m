From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Mon, 06 Jan 2025 00:11:54 +0000
Message-ID: <331398.rc1903378702@nixpkgs.nixlore.dev>
In-Reply-To: <331398.patch.79d26048de8e@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.patch.79d26048de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1903378702
X-GitHub-Login: TomaSajt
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

Only just got word of the fact that buildDotnetModule has finalAttrs support at wanted to share my thoughts.
(I know this line has been updated since, but it's a bit more obvious what's happening here)

Keep in mind that in the current version, the non-prefixed names (e.g executables) are filtered out of the args after transformation.



AFAICT `args //` is there so that you can access the non-prefixed values that have been passed to the builder.
This means since they are not passed to the builder, they are not *actually* part of finalAttrs so you cannot override them.
However you *can* override the prefixed names.
BUT if you used the non-prefixed name instead of the prefixed name when getting the value from ""finalAttrs"" (aka. args // finalAttrs), you will not get the overridden value.

Do we really need `args //`? Couldn't the users just do `lib.fix` or `rec` if they wanted to access those values? I know it would incur extra noise, but at least they wont have false expectations.
