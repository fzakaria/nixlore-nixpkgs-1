From: "dairyisscary" <dairyisscary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.94.1 -> 0.95.0
Date: Wed, 26 Jun 2024 11:18:40 +0000
Message-ID: <322608.rc1654628378@nixpkgs.nixlore.dev>
In-Reply-To: <322608.rc1654566973@nixpkgs.nixlore.dev>
References: <322608@nixpkgs.nixlore.dev> <322608.rc1654566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322608#discussion_r1654628378
X-GitHub-Login: dairyisscary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -56,8 +54,17 @@ rustPlatform.buildRustPackage {
> [...]
> +      # `$HOME` is unset, so nu fallbacks to looking up the passwd dir of the build user
> +      # which is /var/empty, while the expectations do respect $HOME.
> +      set -x
> +      HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
> +        --test-threads=$NIX_BUILD_CORES \
> +        --skip=repl::test_config_path::test_default_config_path \
> +        --skip=repl::test_config_path::test_xdg_config_bad \
> +        --skip=repl::test_config_path::test_xdg_config_empty

i really wanted to write this:
```nix
{
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
  checkType = "debug"; # i also tried the default release here
  checkFlags = [
    "--skip=repl::test_config_path::test_default_config_path"
    "--skip=repl::test_config_path::test_xdg_config_bad"
    "--skip=repl::test_config_path::test_xdg_config_empty"
  ];
}
```

but for whatever reason that has hundreds of failures. as far as i can tell the only difference is a `--target` flag:

from `nix log` output:
```
++cargo test -j 12 --target aarch64-apple-darwin --offline -- --test-threads=12 --skip=repl::test_config_path::test_default_config_path --skip=repl::test_config_path::test_xdg_config_bad --skip=repl::test_config_path::test_xdg_config_empty
```
