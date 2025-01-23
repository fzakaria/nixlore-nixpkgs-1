From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 23 Jan 2025 23:59:10 +0000
Message-ID: <365057.rc1927892019@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923757105@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923757105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927892019
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -112,15 +131,24 @@ let
> [...]
>        # the monolithic GCC build we cannot actually make those choices
>        # independently, so we are just doing `linker` and keeping `useLLVM` for
>        # now.
>        linker =
> -        /**/ if final.useLLVM or false      then "lld"
> -        else if final.isDarwin              then "cctools"
> +        /**/ if final.useLLVM then "lld"
> +        else if final.isDarwin then "cctools"

It wouldn’t need to go to `staging` to just change the label here to `"ld64"`. But I agree that it can wait. (IIRC `ld64` used to be part of the `cctools` distribution anyway?)
