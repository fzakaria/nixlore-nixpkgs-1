From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 14:56:49 +0000
Message-ID: <319153.rc1641892649@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641892649
X-GitHub-Login: flokli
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

I can certainly see a future where we might want to statically link together some rust crates with some static C code (maybe [via Emscripten](https://developer.mozilla.org/en-US/docs/WebAssembly/existing_C_to_Wasm)), and using the nixpkgs cross ecosystem should be the right vehicle for it, no?
