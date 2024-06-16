From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 14:52:57 +0000
Message-ID: <319153.rc1641888230@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641888230
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -356,6 +356,12 @@ rec {
>      useLLVM = true;
>    };
>  
> +  wasm32-unknown-none = {
> +    config = "wasm32-unknown-none-unknown";
> +    rust.rustcTarget = "wasm32-unknown-unknown";
> +    useLLVM = true;
> +  };

I think the way buildRustCrate and crate2nix work is slightly more involved than that, it's not just about passing `--target` to rustc, there's a whole logic of matching dependencies depending on the target's family, arch etc. Crate2nix directly uses the nixpkgs cross compilation logic. Also what you are commenting on is just about having an example of it. I made the logic pretty generic so it will apply to other wasm targets that rust support (haven't tested tho!). I won't die on the hill of having the example, but I honestly really do think it's good have it as it's valuable for documenting how to get it working. I think with the current implementation a person can import nixpkgs with a similar crossSystem but for wasm64-unknown-none-unknown and it will probably work.

I think this is similar to the lib.examples.ghcjs we have (except much less annoying as it's not all over the place in the stdenv logic).
