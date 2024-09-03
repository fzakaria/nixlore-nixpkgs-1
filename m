From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:37:26 +0000
Message-ID: <335751.rc1742369380@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742369380
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -0,0 +1,125 @@
> [...]
> +        export CARGO_TARGET_DIR="$(pwd)/target"
> +
> +        # Tauri doesn't respect $CARGO_TARGET_DIR, but does respect the cargo
> +        # argument...but that doesn't respect `--target`, so we have to use the
> +        # config file
> +        # https://github.com/tauri-apps/tauri/issues/10190
> +        mkdir -p .cargo
> +        printf '\nbuild.target-dir = "%s"' "$CARGO_TARGET_DIR" >>.cargo/config.toml

- https://github.com/NixOS/nixpkgs/issues/334857
