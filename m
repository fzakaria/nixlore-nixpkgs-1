From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Fri, 17 Nov 2023 20:17:14 +0000
Message-ID: <267876.rc1397842997@nixpkgs.nixlore.dev>
In-Reply-To: <267876.rc1396339331@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev> <267876.rc1396339331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#discussion_r1397842997
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16962,7 +16965,7 @@ with pkgs;
>      };
>    }).overrideAttrs (old: {
>      configureFlags = old.configureFlags ++ ["--set=build.docs=false"];
> -  });
> +  }));
>  
>    makeRustPlatform = callPackage ../development/compilers/rust/make-rust-platform.nix { };

Done. (Except I left rustc-wasm32 calling wrapRustc rather than doing an override, which I think is clearer.)
