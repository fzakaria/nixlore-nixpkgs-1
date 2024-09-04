From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: Fix build for macOS
Date: Wed, 04 Sep 2024 12:41:38 +0000
Message-ID: <339218.rc1743713691@nixpkgs.nixlore.dev>
In-Reply-To: <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
References: <339218@nixpkgs.nixlore.dev> <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339218#discussion_r1743713691
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,30 +1,35 @@
> [...]
> -    rev = "v${version}";
> +    owner = "sqlitebrowser";
> +    repo = "sqlitebrowser";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-2U0jnL2hmrxynMxEiObl10bKFAFlCrY2hulZ/Ggqimw=";
>    };
>  
> +  patches = lib.optional stdenv.isDarwin ./macos.patch;

We cannot just install the bundle on mac instead? I'm not a mac guy, so apologies if this is a stupid question.
