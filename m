From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 01:07:01 +0000
Message-ID: <365057.rc2009330825@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2009315330@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2009315330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009330825
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -76,6 +77,44 @@ let
> [...]
> +      # now.
> +      linker =
> +        /**/ if final.useLLVM then "lld"
> +        else if final.isDarwin then "cctools"
> +        # "bfd" and "gold" both come from GNU binutils. The existence of Gold
> +        # is why we use the more obscure "bfd" and not "binutils" for this
> +        # choice.
> +        else "bfd";

Alright, understandable.
