From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 13:47:58 +0000
Message-ID: <315257.rc1617280717@nixpkgs.nixlore.dev>
In-Reply-To: <315257.rc1616678146@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.rc1616678146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1617280717
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  libpcap,
> +  libslirp,
> +
> +  enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
> +  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
> +  enableVncRenderer ? false,
> +  unfreeEnableDiscord ? false,
> +  unfreeEnableRoms ? false,

This was copied from the 86Box derivation, which I wrote. I did this because there was already some precedent for it, e.g. in [arm-trusted-firmware](https://github.com/NixOS/nixpkgs/blob/640a41d130792f15b6a4ff12d15f38c048882df7/pkgs/misc/arm-trusted-firmware/default.nix#L10), [xquartz](https://github.com/NixOS/nixpkgs/blob/640a41d130792f15b6a4ff12d15f38c048882df7/pkgs/servers/x11/xquartz/default.nix#L5), and [ark](https://github.com/NixOS/nixpkgs/blob/f26407cd46e642c57fe16a5c51efc9b6e2e95ff5/pkgs/applications/kde/ark/default.nix#L8).

It may well be that I should not have used this convention, but in my opinion for consistency the PCBox derivation shouldn't have arbitrarily different option names for the same features; if this naming scheme is unideal, it should be renamed in the 86Box derivation, too.
