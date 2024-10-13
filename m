From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Sun, 13 Oct 2024 22:22:16 +0000
Message-ID: <340722.rc1798603628@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781396@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1798603628
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -67,20 +84,52 @@
> [...]
>              };
> -            serviceConfig = {
> -              Type = "oneshot";
> -              ExecStart = ''
> -                /bin/mkdir -p -m 0755 /sysroot/.rw-etc/upper /sysroot/.rw-etc/work
> +          })
> +          {
> +            find-etc-metadata-image = {

See above, that doesn't actually work because we don't have `/nix` in initrd.
