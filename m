From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Fri, 03 May 2024 12:22:38 +0000
Message-ID: <284568.rc1589129755@nixpkgs.nixlore.dev>
In-Reply-To: <284568.patch.ef1d463af670@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev> <284568.patch.ef1d463af670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#discussion_r1589129755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -304,7 +356,9 @@ let
> [...]
> -lib.warnIf (buildFlags != "" || buildFlagsArray != "")
> +  lib.warnIf
> +  (buildFlags != "" || buildFlagsArray != "")
>    "Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`"
> -lib.warnIf (builtins.elem "-buildid=" ldflags) "`-buildid=` is set by default as ldflag by buildGoModule"
> +  lib.warnIf
> +  (builtins.elem "-buildid=" ldflags) "`-buildid=` is set by default as ldflag by buildGoModule"
>    package

Please undo the formatting, to have less noise
