From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 18:00:27 +0000
Message-ID: <387013.rc1979953631@nixpkgs.nixlore.dev>
In-Reply-To: <387013.rc1979944366@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev> <387013.rc1979944366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#discussion_r1979953631
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -75,8 +74,7 @@ buildGoModule rec {
> [...]
>        # Insert below the #!/bin/sh shebang
>        echo "$addToPath" | sed "/#!\/bin\/sh/r /dev/stdin" $src/scripts/assume >> $out/bin/assume
> -    ''
> -    + lib.optionalString withFish ''
> +
>        # Install fish script
>        install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
>        substituteInPlace $out/share/assume.fish \

@SuperSandro2000 I believe the shebang won't even be evaluated in this particular use-case, as [`granted`'s documentation](https://docs.commonfate.io/granted/troubleshooting#fish) points to using it via `source <file>` (I'm guessing that's why it has been placed in `$out/share/assume.fish`). Same for [nix-community/home-manager#6549 (granted.nix#L36)](https://github.com/nix-community/home-manager/blob/c07a791f7139c7b827c33afa92d39bcc8a393196/modules/programs/granted.nix#L36).

But, afaik, given shebangs are (most often) interpreted by the kernel (e.g.: on Linux that's `binfmt_script`, I believe), we shouldn't rely on `PATH` for the **interpreter**'s path - i.e. using a non-absolute path -, hence why an **absolute** path of `/usr/bin/env` is commonly used for executable scripts (and why NixOS provides it at that specific location), because then it's `env`'s role (i.e. already in userspace) to perform the `PATH` lookup of the executable.

**tl;dr**: I'd either change the `substituteInPlace` to `"/usr/bin/env fish"` / `"${coreutils}/bin/env fish"` or remove it entirely, but preferably the former. (Ideally using `--replace-fail` and including `#!` in the search.)
