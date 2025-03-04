From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 19:29:51 +0000
Message-ID: <386368.rc1980109004@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980109004
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,217 @@
> [...]
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Whether to allow editing the boot entries before booting them.
> +        It is recommended to set this to false, as it allows gaining root
> +        access by passing `init=/bin/sh` as a kernel parameter.
> +      '';
> +    };

https://github.com/NixOS/nixpkgs/blob/7611aea8d5db655461da5ffe0e7373d730b0d5f8/nixos/modules/programs/wayland/hyprland.nix#L55-L67

Use `mkEnableOption` here too, you can add custom description like above.
