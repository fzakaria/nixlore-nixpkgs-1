From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Thu, 31 Oct 2024 15:01:28 +0000
Message-ID: <352629.rc1824630972@nixpkgs.nixlore.dev>
In-Reply-To: <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev> <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#discussion_r1824630972
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -183,6 +183,26 @@ let
>           || isWasm                                                     # WASM
>          ) && !isStatic;
>  
> +      # Controls whether libunwind is enabled.
> +      hasStackUnwinding = !(final.isWasm || final.isFreeBSD || final.isDarwin || final.isNone);

I think we might need to split this, because these cases are slightly different:
1. On FreeBSD and Darwin there _is_ unwinding, but we want to use the system `libunwind`.
2. On WASM and bare metal we don't want unwinding at all.
