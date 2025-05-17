From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Sat, 17 May 2025 01:48:19 +0000
Message-ID: <387308.rc2093823614@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc2093819927@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc2093819927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r2093823614
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    valgrind
> +    llvmPackages.clang
> +  ];
> +
> +  checkPhase = ''
> +    NIX_GLIBC_PATH=${glibcPath} NIX_LIBGCC_S_PATH=${libGccSPath} cargo test --release --workspace --exclude test_mono --exclude uitest -- --skip glue_cli_tests

`nix build nixpkgs#valgrind`
```
       error: Package ‘valgrind-3.24.0’ in /nix/store/62012iw0p6jmw604ivhbhfk0cgq1qp2f-source/pkgs/by-name/va/valgrind/package.nix:104 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
