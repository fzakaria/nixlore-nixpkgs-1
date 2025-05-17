From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Sat, 17 May 2025 01:39:39 +0000
Message-ID: <387308.rc2093819927@nixpkgs.nixlore.dev>
In-Reply-To: <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r2093819927
X-GitHub-Login: SigmaSquadron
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

This is probably what's causing the build to be skipped on Darwin. You can't depend on `glibc`.
