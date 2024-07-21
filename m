From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:17:11 +0000
Message-ID: <324693.rc1685813425@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685813425
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> +    installPhase =
> +      # Create $out directories and copy build output.
> +      ''
> +        mkdir -p $out $out/share $out/share/man
> +        cp -prvd dist/install/nix/store/*/* $out/
> +        cp -prvd dist/install/boot $out/boot
> +        cp -prvd dist/install/etc $out
> +        cp -dR docs/man1 docs/man5 $out/share/man/

Those lines are kept from the previous commit. (I guess the diff says I added them because of `nixfmt`)

Could you elaborate on what exactly is hard to read here? Seems self-explanatory to me that line 306 copies the binaries and libraries, line 307 copies the kernel and EFI file, line 308 copies the Xen configuration defaults, and line 309 copies the manual.
