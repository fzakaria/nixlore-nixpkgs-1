From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sat, 17 May 2025 12:37:44 +0000
Message-ID: <407790.rc2094112884@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094112884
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

Yeah, I would prefer to avoid it. We need to express “`targetPlatform` is exactly like `hostPlatform` except static”. I don’t know a good way to do that, since it adjusts more than just `isStatic` so a hack like `// { isStatic = true; }` doesn’t suffice. Otherwise this would trigger on Darwin‐to‐static‐Linux cross, say; we only want it when the only difference is static, since that’s where Rust falls down. (We don’t want to trigger it on every case where the platform triples match but the platforms are unequal, either, because maybe you customized something more esoteric than static – say, using LLD on Darwin – in which case the Rust build will probably still have issues but we shouldn’t hide them.)
