From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update cargo.lock
Date: Mon, 05 Aug 2024 07:27:23 +0000
Message-ID: <332269.rc1703661456@nixpkgs.nixlore.dev>
In-Reply-To: <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev> <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269#discussion_r1703661456
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -35,7 +35,11 @@ pushd "$SCRIPT_DIR"
>  # Build date
>  sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' package.nix
>  
> +# Cargo.lock
> +curl -L -o 'Cargo.lock' "https://raw.githubusercontent.com/sxyazi/yazi/$tagName/Cargo.lock"
> +git add 'Cargo.lock'

If the script is gonna use `git`, we must add it to the `nix-shell` packages above, right?
