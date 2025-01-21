From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 14:54:30 +0000
Message-ID: <365057.rc1923875253@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923757105@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923757105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923875253
X-GitHub-Login: RossComputerGuy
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

Yeah, I also would want it to be a later change since I don't want to push this to staging and having to wait for staging.
