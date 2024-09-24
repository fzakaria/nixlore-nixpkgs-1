From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 24 Sep 2024 11:26:52 +0000
Message-ID: <335751.rc1773156226@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742368923@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742368923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1773156226
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -0,0 +1,125 @@
> [...]
> +    if [ ! -z "${buildAndTestSubdir-}" ]; then
> +        # ensure the output doesn't end up in the subdirectory
> +        export CARGO_TARGET_DIR="$(pwd)/target"
> +
> +        # Tauri doesn't respect $CARGO_TARGET_DIR, but does respect the cargo
> +        # argument...but that doesn't respect `--target`, so we have to use the
> +        # config file
> +        # https://github.com/tauri-apps/tauri/issues/10190

I have worked on a patch to fix this on @getchoo repo. 
https://github.com/getchoo-contrib/nixpkgs/pull/14
