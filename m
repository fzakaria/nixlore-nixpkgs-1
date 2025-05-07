From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Wed, 07 May 2025 17:18:19 +0000
Message-ID: <404512.rc2078112865@nixpkgs.nixlore.dev>
In-Reply-To: <404512.patch.98313e2b81c0@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev> <404512.patch.98313e2b81c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#discussion_r2078112865
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -132,13 +132,22 @@ let
> [...]
> +    (lib.mkRemovedOptionModule [ "boot" "initrd" "systemd" "strip" ] ''
> +      It only saved ~1MiB of initramfs size.
> +
> +      And potentially caused many issues by causing kernel modules to
> +      be unloadable.
> +    '')
> +
> +  ];

```suggestion
    (lib.mkRemovedOptionModule [ "boot" "initrd" "systemd" "strip" ] ''
      The option to strip ELF files in initrd has been removed.
      It only saved ~1MiB of initramfs size, but caused a few issues
      like unloadable kernel modules.
    '')
  ];
```
