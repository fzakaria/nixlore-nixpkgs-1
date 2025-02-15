From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: enable bpfe library targets
Date: Sat, 15 Feb 2025 11:22:34 +0000
Message-ID: <382166.rc1957095308@nixpkgs.nixlore.dev>
In-Reply-To: <382166.rc1957074337@nixpkgs.nixlore.dev>
References: <382166@nixpkgs.nixlore.dev> <382166.rc1957074337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382166#discussion_r1957095308
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_84.nix b/pkgs/development/compilers/rust/1_84.nix
> @@ -50,6 +47,14 @@ import ./default.nix
> [...]
>  
> +    # The docs stage of Rust's bootstrapping is broken for no_std targets, as
> +    # for these, it determines an empty set of libraries to build the docs for,
> +    # which in turn results in an attempt to build docs for all libraries.
> +    # For rustc only targetting no_std, this was circumvented by passing the
> +    # `--disable-docs` flag, but when we mix no_std and std targets, we still
> +    # want docs to be built for just the std targets.
> +    rustcPatches = [ ./skip-no-std-docs.patch ];

> Yup, I'm definitely planning to upstream this, but that will likely take a long while until it reaches nixpkgs, so to unblock eBPF crates I didn't want one PR to depend on the other.

I do.  I don't want to be committed to keeping a custom behaviour around we don't know that upstream will be okay with.
