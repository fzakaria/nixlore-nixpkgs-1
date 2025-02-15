From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: enable bpfe library targets
Date: Sat, 15 Feb 2025 09:16:26 +0000
Message-ID: <382166.rc1957074337@nixpkgs.nixlore.dev>
In-Reply-To: <382166.patch.3f9baa318a55@nixpkgs.nixlore.dev>
References: <382166@nixpkgs.nixlore.dev> <382166.patch.3f9baa318a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382166#discussion_r1957074337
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

Has this patch been proposed upstream?  This is the kind of patch we could easily end up having to keep around forever, and that might break again in more complicated ways due to upstream not being responsible for it, making it difficult to maintain rustc in Nixpkgs (which is already hard enough).

This is an upstream bug, and the fix should be upstream too.  Working around it in Nixpkgs should be an absolute last resort.
