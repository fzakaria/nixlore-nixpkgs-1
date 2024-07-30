From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 15 -> 16 for 24.11+
Date: Tue, 30 Jul 2024 19:25:22 +0000
Message-ID: <329611.rc1697467876@nixpkgs.nixlore.dev>
In-Reply-To: <329611.patch.bf2d040432f7@nixpkgs.nixlore.dev>
References: <329611@nixpkgs.nixlore.dev> <329611.patch.bf2d040432f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329611#discussion_r1697467876
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25942,20 +25942,20 @@ with pkgs;
>      postgresql_15_jit
>      postgresql_16_jit
>    ;
> -  postgresql = postgresql_15;
> -  postgresql_jit = postgresql_15_jit;
> +  postgresql = postgresql_16;
> +  postgresql_jit = postgresql_16_jit;

I think we should decouple this change from the "default server version for a nixos release" change in the future. Imho, we should use `libpq.so` from postgresql 17 as soon as we have it available and not wait a year until the default server version is updated.
