From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for `cargo::rustc-cdylib-link-arg`
Date: Mon, 01 Jul 2024 01:18:18 +0000
Message-ID: <323110.rc1660355429@nixpkgs.nixlore.dev>
In-Reply-To: <323110.patch.1cf6e5eaa185@nixpkgs.nixlore.dev>
References: <323110@nixpkgs.nixlore.dev> <323110.patch.1cf6e5eaa185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323110#discussion_r1660355429
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -209,6 +210,9 @@ in ''
>       EXTRA_LINK_LIBS=$(sed -n "s/^cargo::\{0,1\}rustc-link-lib=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
>       EXTRA_LINK_SEARCH=$(sed -n "s/^cargo::\{0,1\}rustc-link-search=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ' | sort -u)
>  
> +     CRATE_TYPE_IS_CDYLIB="${if lib.elem "cdylib" crateType then "true" else ""}"

Can you wrap these two in an inline optionalString? Also no need for if else in that case.
