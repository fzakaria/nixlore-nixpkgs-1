From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 15:12:56 +0000
Message-ID: <319153.rc1641902444@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641902444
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

I don't think Emscripten is particularly related tbh. As I previously mentioned a better example is ghcjs, this target is more like ghcjs, it targets the web, it doesn't have a libc, it's compiler specific (rustc) (maybe TinyGo too?), except ghcjs is much more obtrusive as there a couple of explicit conditionals referencing it in the stdenv logic. The changes in this PR are meant to be somewhat generic and only touch buildRustCrate for now.
