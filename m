From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: Fix build for macOS
Date: Wed, 04 Sep 2024 14:03:41 +0000
Message-ID: <339218.rc1743868635@nixpkgs.nixlore.dev>
In-Reply-To: <339218.rc1743713691@nixpkgs.nixlore.dev>
References: <339218@nixpkgs.nixlore.dev> <339218.rc1743713691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339218#discussion_r1743868635
X-GitHub-Login: tfc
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

`.app` bundles are typically installed on macOS by copying them to `/Applications/...`, but I wouldn't want nix do that for me...

If this was a home-manager installation, it would be a different thing, but the .app bundle is broken anyway without all the qt-related wrapping.

This PR makes the command line package "just work" as it does on linux.
