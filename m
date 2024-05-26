From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix static compilation
Date: Sun, 26 May 2024 13:04:32 +0000
Message-ID: <314824.rc1615193899@nixpkgs.nixlore.dev>
In-Reply-To: <314824.rc1615173450@nixpkgs.nixlore.dev>
References: <314824@nixpkgs.nixlore.dev> <314824.rc1615173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314824#discussion_r1615193899
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -65,6 +65,19 @@ in stdenv.mkDerivation {
> [...]
> +
> +  # Cargo won't compile to target/release but to target/<RUST_TARGET>/release when a target is
> +  # explicitly defined. The build-system however expects target/release. Hence we just symlink from
> +  # the latter to the former.
> +  preBuild = ''
> +    mkdir --parent -- rustybits/target/release
> +    ln --relative --symbolic -- \
> +      $PWD/rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a \

~~Unfortunately not. The `TARGET` in `ln TARGET LINK_NAME` does not exist at the point in time when creating the symlink. Hence `ln` does no magic in resolving things, and we end up with a relative symlink inside `rustybits/target/release` that points to (no leading symbols!) `rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a`, when instead it should point to `../../../rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a`.~~

Despite all that, `./` has the same effect of `$PWD/`. Just not having anything in front of the paths doesn't work.

Now why the `--relative`? So that this step works even when not building instide `/build`, e.g. when using a nix-shell!

Edit: second guessing my first statement, now checking with `.` instead of `$PWD`.
Edit 2: yup, I'm wrong.
