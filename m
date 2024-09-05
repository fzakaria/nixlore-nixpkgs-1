From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 05 Sep 2024 17:53:14 +0000
Message-ID: <335751.rc1745948071@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742368923@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742368923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1745948071
X-GitHub-Login: getchoo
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

Yep, `--target-dir` is respected now. What I'm trying to explain here though is that when it's used alongside the target `--target` argument, it still tries to use `target/<release type>` as the target directory even though `cargo` will actually output to `target/<target triple>/<release type>`

I should probably make a patch/issue for this at some point, I just haven't had the time lol
