From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: 0.23.0 -> 0.24.0
Date: Thu, 12 Oct 2023 03:47:02 +0000
Message-ID: <260560.rc1356024989@nixpkgs.nixlore.dev>
In-Reply-To: <260560.rc1356018759@nixpkgs.nixlore.dev>
References: <260560@nixpkgs.nixlore.dev> <260560.rc1356018759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260560#discussion_r1356024989
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
> @@ -38,7 +38,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    "--skip=pager_basic"
> +    "--skip=pager_basic_arg"
> +    "--skip=pager_env_bat_pager_override_config"
> +    "--skip=pager_env_pager_nooverride_config"
> +    "--skip=pager_more"
> +    "--skip=pager_most"
> +    "--skip=pager_overwrite"
> +  ];

These test cases are failing because they depends on `more` command as the `pager`.
We skipped the `parger_more` test case and `parger_most` test case in the past, so I skip the test cases that depends on `more`.
```
---- alias_pager_disable_long_overrides_short stdout ----
thread 'alias_pager_disable_long_overrides_short' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-
vendor.tar.gz/assert_cmd/src/cmd.rs:558:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- config_read_arguments_from_file stdout ----
thread 'config_read_arguments_from_file' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.ta
r.gz/assert_cmd/src/cmd.rs:558:17

---- env_var_bat_paging stdout ----
thread 'env_var_bat_paging' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_arg_override_env_noconfig stdout ----
thread 'pager_arg_override_env_noconfig' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_arg_override_env_withconfig stdout ----
thread 'pager_arg_override_env_withconfig' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_basic stdout ----
thread 'pager_basic' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_basic_arg stdout ----
thread 'pager_basic_arg' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_env_bat_pager_override_config stdout ----
thread 'pager_env_bat_pager_override_config' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_most_from_bat_pager_env_var stdout ----
thread 'pager_most_from_bat_pager_env_var' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_most_from_pager_arg stdout ----
thread 'pager_most_from_pager_arg' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_most_from_pager_env_var stdout ----
thread 'pager_most_from_pager_env_var' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_most_with_arg stdout ----
thread 'pager_most_with_arg' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17

---- pager_overwrite stdout ----
thread 'pager_overwrite' panicked at 'Failed to spawn Command { cmd: "more", stdin: None, timeout: None }: No such file or directory (os error 2)', /build/bat-0.24.0-vendor.tar.gz/assert_cmd/src/cmd.rs:558:17


failures:
    alias_pager_disable_long_overrides_short
    config_read_arguments_from_file
    env_var_bat_paging
    pager_arg_override_env_noconfig
    pager_arg_override_env_withconfig
    pager_basic
    pager_basic_arg
    pager_env_bat_pager_override_config
    pager_env_pager_nooverride_config
    pager_more
    pager_most_from_bat_pager_env_var
    pager_most_from_pager_arg
    pager_most_from_pager_env_var
    pager_most_with_arg
    pager_overwrite
```
