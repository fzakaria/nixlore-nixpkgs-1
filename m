From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: Rust cleanups
Date: Tue, 19 Nov 2024 05:16:29 +0000
Message-ID: <356281.rc1847655975@nixpkgs.nixlore.dev>
In-Reply-To: <356281.rc1845233564@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev> <356281.rc1845233564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281#discussion_r1847655975
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1714,15 +1688,12 @@ won't take effect until you reboot the system.
> [...]
> -
> -        for unit in units {
> +        eprintln!(
> +            "reloading the following units: {}",
> +            format_unit_set(&units_to_reload)
> +        );
> +
> +        for unit in &units_to_reload {

Can you explain how that restores the previous behavior?

To be clear, I'm not married to the previous behavior. I just wanted to note that this is different.
