From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Mon, 17 Mar 2025 05:32:00 +0000
Message-ID: <352629.rc1997958337@nixpkgs.nixlore.dev>
In-Reply-To: <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev> <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#discussion_r1997958337
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -194,6 +194,34 @@ let
>           || isWasm                                                     # WASM
>          ) && !isStatic;
>  
> +      # Whether the system provides its own libunwind implementation that we
> +      # should use.
> +      hasSystemLibunwind = final.isFreeBSD || final.isDarwin;

I don't think this works since we have multiple unwinder implementations.
- LLVM libunwind
- Darwin libunwind
- non-GNU libunwind
- GCC's unwinder

Instead, I think treating it like an enum like #365057 does works best imo.
