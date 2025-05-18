From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sun, 18 May 2025 12:07:27 +0000
Message-ID: <407790.rc2094504674@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094504674
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -97,24 +98,60 @@ in
> [...]
> +          #
> +          # The longer‐term fix would be to get Rust to use a more
> +          # nuanced understanding of platforms, such as by explicitly
> +          # constructing and passing Rust JSON target definitions that
> +          # let us distinguish the platforms in cases like these. That
> +          # would also let us supplant various hacks around the
> +          # wrappers and hooks that we currently need.
> +          if fastCross && lib.systems.equals stdenv.targetPlatform pkgsStatic.stdenv.targetPlatform then

That would be a worse hack and make things less correct rather than more: Rust builds try to link executables for the build platform (for build tools etc.) and the host platform (for the built compiler) – in this case because of `fastCross` I believe it’s always the build platform – but because we specify the tools for the target last, they win. We shouldn’t be providing dependencies for the target platform to link into build‐time binaries.

It’s possible that the Rust build never actually links anything for the target platform (because why would it?) and another alternative may be to just not specify the linker for it at all. Apparently the built compiler doesn’t remember the settings you tell the bootstrap about, so this may have no downsides? It’d still behave incorrectly when you want to use a different C compiler, though.
