From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cratedb: init at 5.9.5
Date: Sun, 15 Dec 2024 19:20:58 +0000
Message-ID: <359693.rc1885816645@nixpkgs.nixlore.dev>
In-Reply-To: <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev> <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693#discussion_r1885816645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      CrateDB's blazing-fast distributed query execution engine parallelizes query workloads across
> +      the whole cluster.
> +    '';
> +    homepage = "https://cratedb.com/database";
> +    changelog = "https://cratedb.com/docs/crate/reference/en/latest/appendices/release-notes/${version}.html";
> +    license = with lib.licenses; [ asl20 ];
> +    # FIXME: Somehow dependencies are platform-dependent. Somehow.
> +    platforms = [ "x86_64-linux" ];

Could we extend platforms and mark broken instead on those where it doesn't work?

It's better to communicate the intent to make this work eventually via platforms.
