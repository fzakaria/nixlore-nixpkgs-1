From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sat, 17 May 2025 16:34:49 +0000
Message-ID: <407790.rc2094162213@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094162213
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

> I think the "only" is wrong here in both cases. Rust will have a problem if there is a difference for static, no matter whether there are other differences (except triple ofc), right?

Right, but I can only guarantee the resulting compiler will be correct for your configuration if that’s the *only* difference. It shouldn’t be linking any executables for the target platform, but I think it *does* build C code within some crates. So if you assemble a cursed GCC Darwin platform that also happens to mismatch on static, and we give you the `pkgsBuildBuild` Rust, then we’re silently discarding your preference rather than giving you an “honest” build that probably falls over. (FWIW, the exact way in which it doesn’t work properly is that we pass the linker, C compiler, etc. as arguments to `./configure` based on the Rust target for all the platforms, and the last one on the command line just happens to win.)

In other words I want to tightly scope the hack to the thing that definitely actually works and not obscure any other issues, which is where the desire for an exact comparison modulo static‐vs.‐dynamic comes from. The nice thing about `pkgsStatic` here is that it lets us get “the static version of the platform” to compare against, but obviously it’d be nicer to do it without risking instantiating a whole Nixpkgs. (Oh no, this is exactly the kind of functionality the cascading package sets need, isn’t it…)

That said, since the actual Rust build can silently fail to give you what you want too, it wouldn’t be the end of the world to do a more naive check if there’s no acceptable way to express it…
