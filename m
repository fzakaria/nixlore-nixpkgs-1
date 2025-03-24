From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 15:37:30 +0000
Message-ID: <392710.rc2010429591@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010407190@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010407190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010429591
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +(buildPgrxExtension.override {
> +  # Upstream only works with a fixed version of cargo-pgrx for each release,
> +  # so we're pinning it here to avoid future incompatibility.
> +  cargo-pgrx = cargo-pgrx_0_12_9;
> +  rustPlatform = rustPlatform';
> +})
> +  rec {
> +    inherit postgresql;

You mean why are we passing `postgresql` to `buildPgrxExtension`? The function requires it, since it needs to bind against a specific postgres version: https://github.com/NixOS/nixpkgs/blob/a13cc0bc42a89a025f545c4a17f25e6300710f39/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix#L44-L45
