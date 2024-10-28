From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 18:56:55 +0000
Message-ID: <351928.rc1819594352@nixpkgs.nixlore.dev>
In-Reply-To: <351928.rc1819514657@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.rc1819514657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819594352
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,274 @@
> [...]
> +    let refs = build_reference_map(attrs.graph);
> +
> +    let closure = collect_paths_with_priority(&attrs.paths, 1, &refs)?;
> +    let closure32 = collect_paths_with_priority(&attrs.paths32, 2, &refs)?;
> +
> +    let plan = build_plan(closure, closure32)?;
> +
> +    let out_dir = env::var("out")?;

Those are the "this should never happen" types of failures, those environment variables are set by Nix/stdenv itself.
