From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 18:42:51 +0000
Message-ID: <392710.rc2157510779@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2157506244@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2157506244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2157510779
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +let
> +  buildPgrxExtension' = buildPgrxExtension.override {
> +    # Upstream only works with a fixed version of cargo-pgrx for each release,
> +    # so we're pinning it here to avoid future incompatibility.
> +    cargo-pgrx = cargo-pgrx_0_14_1;
> +  };
> +
> +  # Follow upstream and use rust-jemalloc-sys on linux aarch64 and x86_64

Does anyone have an aarch64-linux machine that can test this to see if it's affected? Otherwise, should I do a similar patch?
