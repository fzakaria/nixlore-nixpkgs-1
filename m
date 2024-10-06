From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Only setup nix-related tmpfiles if nix is enabled
Date: Sun, 06 Oct 2024 23:49:20 +0000
Message-ID: <343784.rc1789306368@nixpkgs.nixlore.dev>
In-Reply-To: <343784.rc1788655767@nixpkgs.nixlore.dev>
References: <343784@nixpkgs.nixlore.dev> <343784.rc1788655767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343784#discussion_r1789306368
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -281,15 +281,19 @@ in
> [...]
> +    ++ [
>        "R! /etc/group.lock                    -    -    -    - -"
>        "R! /etc/passwd.lock                   -    -    -    - -"
>        "R! /etc/shadow.lock                   -    -    -    - -"
> +    ] ++ lib.optionals config.nix.enable [
>        "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
>        "R! /nix/var/nix/temproots             -    -    -    - -"
>      ];

Yea, I agree. Such reordering is unnecessary and inappropriate. It's fine as is.
