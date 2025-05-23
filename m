From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Fri, 23 May 2025 12:14:13 +0000
Message-ID: <387308.rc2104464262@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc2093819927@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc2093819927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r2104464262
X-GitHub-Login: Anton-4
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

> Why is the path being set here?

On e.g. x64 linux (without nix) we use the file /lib64/ld-linux-x86-64.so.2 but with nix that would lead to incompatibility issues (e.g. `version GLIBC_2.34 not found`). So we set NIX_GLIBC_PATH to make sure everything is compatible.
