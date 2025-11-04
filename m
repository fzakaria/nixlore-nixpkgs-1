From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Tue, 04 Nov 2025 16:57:49 +0000
Message-ID: <414558.rc2491317942@nixpkgs.nixlore.dev>
In-Reply-To: <414558.patch.a4bc70d4b437@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.patch.a4bc70d4b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2491317942
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -335,6 +335,25 @@ rec {
> [...]
> +      let
> +        bintools = stdenv.cc.bintools.override {
> +          extraBuildCommands = ''
> +            wrap ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +          '';
> +        };

> Wild doesn't need to be wrapped

To be clear, this is the thing I would call "wrapped wild".

CC @NixOS/nixpkgs-core @infinisil this is kind of an interesting case. To do the existing style attribute names with `by-name`, we would need to do  `pkgs/by-name/wi/wild-unwrapped/package.nix` and then make this little bit `wild = ....` (or a tiny  `pkgs/by-name/wi/wild/package.nix`. But that feels like an abuse of `by-name`.

What this makes me wonder if whether we should switch from `*-unwrapped` to `*-wrapped`, and make the base package the "unopinionated" unwrapped one.
