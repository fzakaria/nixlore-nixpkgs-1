From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 14:36:12 +0000
Message-ID: <319153.rc1641884644@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641884644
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

Maybe? Idk of enough languages that can compile to WASI-less wasm. I can rename it to wasm32-web if you prefer that. It seems something like TinyGo can use that maybe?
