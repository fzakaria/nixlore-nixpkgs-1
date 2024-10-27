From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Allow setting arbitrary console modes
Date: Sun, 27 Oct 2024 09:02:32 +0000
Message-ID: <332239.rc1818016641@nixpkgs.nixlore.dev>
In-Reply-To: <332239.rc1818008199@nixpkgs.nixlore.dev>
References: <332239@nixpkgs.nixlore.dev> <332239.rc1818008199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332239#discussion_r1818016641
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -274,26 +274,32 @@ in
> [...]
> +        either (enum [
> +          "0"
> +          "1"
> +          "2"
> +          "auto"
> +          "max"
> +          "keep"
> +        ]) ints.unsigned;

IMO "5" makes no sense as an explicitly allowed option, it's completely arbitrary. The ability to use it was only added recently and never made it into a stable release, so I don't think it will be much of a problem to remove it.

0 through 2 actually have [special meaning according to the systemd-boot documentation](https://www.freedesktop.org/software/systemd/man/latest/loader.conf.html#console-mode), so I don't mind that they're allowed as strings alongside the other special values.
