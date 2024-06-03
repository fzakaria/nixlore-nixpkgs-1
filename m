From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 03 Jun 2024 14:53:43 +0000
Message-ID: <314998.rc1624602896@nixpkgs.nixlore.dev>
In-Reply-To: <314998.patch.c2c0b5d9451c@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.patch.c2c0b5d9451c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1624602896
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33892,6 +33892,9 @@ with pkgs;
>      toolsOnly = true;
>    };
>  
> +  # variant of qemu building user space emulator only - intended to be used from pkgsStatic
> +  qemu-user = callPackage ../applications/virtualization/qemu/user.nix {};

This should be inlined like the other variants, otherwise overriding won't work.
