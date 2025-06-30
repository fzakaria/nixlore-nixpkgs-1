From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: disable broken/flaky tests
Date: Mon, 30 Jun 2025 21:04:33 +0000
Message-ID: <421324.rc2175950992@nixpkgs.nixlore.dev>
In-Reply-To: <421324.patch.99ed3aeed2c5@nixpkgs.nixlore.dev>
References: <421324@nixpkgs.nixlore.dev> <421324.patch.99ed3aeed2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421324#discussion_r2175950992
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -359,6 +365,12 @@ buildPythonPackage rec {
>        "test_log_media_prefixed_with_multiple_slashes"
>        "test_log_media_saves_to_run_directory"
>        "test_log_media_with_path_traversal"
> +
> +      # HandleAbandonedError / SystemExit when run in sandbox
> +      "test_makedirs_raises_oserror__uses_temp_dir"
> +
> +      #  AssertionError: Not all requests have been executed

```suggestion
      # AssertionError: Not all requests have been executed
```
nit
