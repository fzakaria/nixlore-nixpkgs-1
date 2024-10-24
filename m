From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Thu, 24 Oct 2024 21:41:08 +0000
Message-ID: <351028.rc1815724380@nixpkgs.nixlore.dev>
In-Reply-To: <351028.patch.4026e88664f7@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev> <351028.patch.4026e88664f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#discussion_r1815724380
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_82.nix b/pkgs/development/compilers/rust/1_82.nix
> @@ -105,7 +105,13 @@ import ./default.nix
> [...]
> -    bootstrapVersion = "1.81.0";
> +    bootstrapVersion =
> +      # Exceptionally we build the riscv64-linux compiler from the same
> +      # bootstrap version when compiling natively because the distributed
> +      # 1.81.0 binary cannot build the 1.82.0 compiler on that platform.
> +      # https://github.com/rust-lang/rust/issues/129268.
> +      # Remove this when bumping to 1.83.0.
> +      if stdenv.targetPlatform.isRiscV64 then "1.82.0" else "1.81.0";

Shouldn't this be buildPlatform?  Whether the 1.82.0 tarball is used depends on whether we're building _from_ RISC-V, right?

But also, maybe it would be better to just use 1.82.0 on all platforms for this release, to avoid confusing divergences like this?  I'm pretty sure the comment above that says "MUST be one version prior" is not accurate, because my understanding is that rustc also always supports building a released compiler with itself.
