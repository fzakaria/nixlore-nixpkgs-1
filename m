From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sun, 21 Jul 2024 15:34:51 +0000
Message-ID: <319576.rc1685764969@nixpkgs.nixlore.dev>
In-Reply-To: <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685764969
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,58 @@
> [...]
> +        pname = "cord.nvim-rust";
> +        inherit version src;
> +
> +        cargoSha256 = "sha256-6FYf4pHEPxvhKHHPmkjQ40zPxaiypnpDxF8kNH+h+tg=";
> +
> +        buildPhase = ''
> +          cargo build --release --lib
> +        '';

You have manually overriden the `buildPhase` to add `--lib` ?
If so, you might be able to simply pass it using `cargoBuildFlags` ?
