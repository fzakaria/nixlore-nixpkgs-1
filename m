From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandwhich: add shell completions and man page, add `meta.changelog`
Date: Wed, 31 Jan 2024 01:00:32 +0000
Message-ID: <285103.rc1472182451@nixpkgs.nixlore.dev>
In-Reply-To: <285103.rc1472147748@nixpkgs.nixlore.dev>
References: <285103@nixpkgs.nixlore.dev> <285103.rc1472147748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285103#discussion_r1472182451
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
> @@ -23,11 +23,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    export BANDWHICH_GEN_DIR=_shell-files
> +    mkdir -p $BANDWHICH_GEN_DIR
> +  '';
> +
> +  postInstall = ''
> +    installManPage $BANDWHICH_GEN_DIR/bandwhich.1
> +
> +    installShellCompletion $BANDWHICH_GEN_DIR/bandwhich.{bash,fish} \

`installShellCompletion` has a bunch of auto-detection logic[^1].

This essentially boils down to:
- `--cmd` isn't needed, because the completions already contain the command (e.g. `bandwhich` in `bandwhich.bash`)
- `bandwhich.bash` and `bandwhich.fish` have proper file extensions (`.bash` and `.fish`) from which the shell is automatically inferred[^2]
- `_bandwhich` for zsh is the only completion that needs special care, unless one wants an ugly `installShellCompletion: warning: assuming path $arg is zsh; please specify with --zsh` warning  [^3]

But I can use your version/variant, if you prefer it that way. No hard feelings.

[^1]: https://github.com/NixOS/nixpkgs/blob/55ad4874cf42a9c1425840a9907a68234b74945a/pkgs/build-support/setup-hooks/install-shell-files.sh#L52-L97

[^2]: https://github.com/NixOS/nixpkgs/blob/55ad4874cf42a9c1425840a9907a68234b74945a/pkgs/build-support/setup-hooks/install-shell-files.sh#L162-L167

[^3]: https://github.com/NixOS/nixpkgs/blob/55ad4874cf42a9c1425840a9907a68234b74945a/pkgs/build-support/setup-hooks/install-shell-files.sh#L168-L172
