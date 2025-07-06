From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 01:21:06 +0000
Message-ID: <422798.rc2187878018@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187878018
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -988,15 +995,23 @@ dry-activate: show what would be done if this configuration were activated
> [...]
>      let out = PathBuf::from(required_env("OUT")?);
>      let toplevel = PathBuf::from(required_env("TOPLEVEL")?);
>      let distro_id = required_env("DISTRO_ID")?;
>      let pre_switch_check = required_env("PRE_SWITCH_CHECK")?;
>      let install_bootloader = required_env("INSTALL_BOOTLOADER")?;
>      let locale_archive = required_env("LOCALE_ARCHIVE")?;
>      let new_systemd = PathBuf::from(required_env("SYSTEMD")?);
> +    let log_level = if std::env::var("STC_DEBUG").is_ok() {

Is `STC_DEBUG` documented?
