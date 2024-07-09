From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-desktop-2024-6.4
Date: Tue, 09 Jul 2024 12:19:46 +0000
Message-ID: <325742.c2217503384@nixpkgs.nixlore.dev>
In-Reply-To: <325742@nixpkgs.nixlore.dev>
References: <325742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325742#issuecomment-2217503384
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yep, same error on my machine, as well as in [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.bitwarden-desktop.x86_64-linux) I guess `_logHook` should be exported:
> 
> ```diff
> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> index aeced48e70f3..1e237c32aa63 100644
> --- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
> +++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -139,7 +139,7 @@ in buildNpmPackage rec {
>  
>      pushd ${cargoRoot}
>      export HOME=$(mktemp -d)
> -    export -f cargoCheckHook runHook _eval _callImplicitHook
> +    export -f cargoCheckHook runHook _eval _callImplicitHook _logHook
>      export cargoCheckType=release
>      dbus-run-session \
>        --config-file=${dbus}/share/dbus-1/session.conf \
> ```

I tried this, but failed with a different error

```
/nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1583: export: _logHook: not a function
```
