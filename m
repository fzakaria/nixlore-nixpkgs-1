From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Only setup nix-related tmpfiles if nix is enabled
Date: Sat, 05 Oct 2024 18:15:14 +0000
Message-ID: <343784.rc1788656409@nixpkgs.nixlore.dev>
In-Reply-To: <343784.rc1788655767@nixpkgs.nixlore.dev>
References: <343784@nixpkgs.nixlore.dev> <343784.rc1788655767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343784#discussion_r1788656409
X-GitHub-Login: jmbaur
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

I don't know about this, the tmpfiles rules are ordered by the tmpfiles specifier (`d`, `L`, etc.) and the comments are no longer accurate if we change this ordering. I'd prefer to keep it as it is now.
