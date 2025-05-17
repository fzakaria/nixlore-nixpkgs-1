From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sat, 17 May 2025 13:40:49 +0000
Message-ID: <407790.rc2094125847@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094125847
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

Well, yes: this whole thing is a hack because Rust’s build system equates all targets with the same Rust target name. All builds of the compiler where there are multiple targets with the same Rust target that differ in C compiler, C++ compiler, linker, or `crt-static` are questionable. I am just trying to carve out the most common case that happens to work adequately, and I’d rather miss cases than accidentally provide a misconfigured Rust.

In the long run we should do something smarter as outlined in the comment. But I’d prefer to be too precise over too lenient here.

I think `canExecute` would basically be the same as comparing the Rust targets. It would produce incorrect results in some cases where you’re tweaking linker settings, I think.
