From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Allow setting arbitrary console modes
Date: Sun, 27 Oct 2024 08:16:55 +0000
Message-ID: <332239.rc1818008199@nixpkgs.nixlore.dev>
In-Reply-To: <332239.patch.5faa9e1877c7@nixpkgs.nixlore.dev>
References: <332239@nixpkgs.nixlore.dev> <332239.patch.5faa9e1877c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332239#discussion_r1818008199
X-GitHub-Login: Scrumplex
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

This will break configurations that set this to `"5"`.

Edit: It should be possible to support existing configurations by gating this using stateVersion. Perhaps while we are at it, we should also remove `"0"` through `"2"` and expect users to use integers from stateVersion 25.05 onwards.
