From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 11:33:40 +0000
Message-ID: <355053.rc1837947732@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1837776955@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1837776955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837947732
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5942,7 +5944,17 @@ with pkgs;
> [...]
> +    ({
> +      yarn-berry3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };
> +
> +      yarn-berry4 = callPackage ../development/tools/yarn-berry { };
> +    })
> +    yarn-berry3
> +    yarn-berry4
> +    ;

Well, theoretically it could work I suppose. Question is, what is the preferred way? According to https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions it seems to be preferred with `inherit`  but I'm fine either way
