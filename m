From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Wed, 05 Mar 2025 08:57:38 +0000
Message-ID: <383042.rc1980966889@nixpkgs.nixlore.dev>
In-Reply-To: <383042.rc1979821490@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.rc1979821490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1980966889
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postInstall = ''
> +    set -euo pipefail
> +
> +    # Provide a symlink from `agenix` to `ragenix` for compat
> +    ln -sr "$out/bin/ragenix" "$out/bin/agenix"
> +
> +    # Stdout of build.rs
> +    buildOut=$(grep -m 1 -Rl 'RAGENIX_COMPLETIONS_BASH=/' target/ | head -n 1)

The `target` directory contains
```
.rustc_info.json  CACHEDIR.TAG  release-tmp  x86_64-unknown-linux-gnu
```
And `grep -m 1 -Rl 'RAGENIX_COMPLETIONS_BASH=/' target/` gives
```
target/x86_64-unknown-linux-gnu/release-tmp/build/ragenix-e65ccfdbc2fb3147/output
target/x86_64-unknown-linux-gnu/release/build/ragenix-9ec443067726eed5/output
target/x86_64-unknown-linux-gnu/release/build/ragenix-e65ccfdbc2fb3147/output
target/release-tmp/build/ragenix-e65ccfdbc2fb3147/output
```

I believe we may do `grep -m 1 -Rl 'RAGENIX_COMPLETIONS_BASH=/' target/release-tmp` directly, the file it gives seems to have the same content as `target/x86_64-unknown-linux-gnu/release-tmp/build/ragenix-e65ccfdbc2fb3147/output` (the one selected by `head -n 1`).

Can I proceed like that?
However that snipped was taked from [upstream](https://github.com/yaxitech/ragenix/blob/687ee92114bce9c4724376cf6b21235abe880bfa/default.nix#L63), I don't know if there are other valid reasons why they did that.
