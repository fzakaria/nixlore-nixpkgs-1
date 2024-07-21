From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sun, 21 Jul 2024 16:53:26 +0000
Message-ID: <319576.rc1685777241@nixpkgs.nixlore.dev>
In-Reply-To: <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685777241
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,60 @@
> [...]
> +        '';
> +
> +        cargoBuildFlags = "--lib";
> +
> +        installPhase = ''
> +          mkdir -p $out/lib
> +          cp target/release/libcord.so $out/lib/cord.so
> +        '';

You don't have to specify the build flags at all or call cargo manually if you use `stdenv.hostPlatform.rust.cargoShortTarget`, which looks much cleaner:

```suggestion
        installPhase = let
          cargoTarget = stdenv.hostPlatform.rust.cargoShortTarget;
        in ''
          install -D target/${cargoTarget}/release/libcord.${extension} $out/lib/cord.${extension}
        '';
```
