From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: Rust cleanups
Date: Sat, 16 Nov 2024 20:24:57 +0000
Message-ID: <356281.rc1845233621@nixpkgs.nixlore.dev>
In-Reply-To: <356281.patch.50d99a2c632a@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev> <356281.patch.50d99a2c632a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281#discussion_r1845233621
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1744,15 +1715,12 @@ won't take effect until you reboot the system.
> [...]
> -
> -        for unit in units {
> +        eprintln!(
> +            "restarting the following units: {}",
> +            format_unit_set(&units_to_restart)
> +        );
> +
> +        for unit in &units_to_restart {

ditto w.r.t. the same change on `units_to_reload`
