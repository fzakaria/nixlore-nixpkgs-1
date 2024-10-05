From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Only setup nix-related tmpfiles if nix is enabled
Date: Sat, 05 Oct 2024 18:09:52 +0000
Message-ID: <343784.rc1788655767@nixpkgs.nixlore.dev>
In-Reply-To: <343784.patch.3d6e7d7b560e@nixpkgs.nixlore.dev>
References: <343784@nixpkgs.nixlore.dev> <343784.patch.3d6e7d7b560e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343784#discussion_r1788655767
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # Boot-time cleanup
      "R! /etc/group.lock                    -    -    -    - -"
      "R! /etc/passwd.lock                   -    -    -    - -"
      "R! /etc/shadow.lock                   -    -    -    - -"
    ] ++ lib.optionals config.nix.enable [
      "d  /nix/var                           0755 root root - -"
      "L+ /nix/var/nix/gcroots/booted-system 0755 root root - /run/booted-system"
      "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
      "R! /nix/var/nix/temproots             -    -    -    - -"
    ];
```
