From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 21:38:12 +0000
Message-ID: <386368.rc1978275861@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1977968734@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1977968734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1978275861
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/checksum.nix b/nixos/tests/limine/checksum.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ];
> +    nodes.machine =
> +      { ... }:
> +      {
> +        virtualisation.useBootLoader = true;
> +        virtualisation.useEFIBoot = true;
> +
> +        boot.loader.efi.canTouchEfiVariables = true;

As far as I can tell, the main issue is that by default, `vmWithBootLoader` only adds a separate boot partition when set to EFI mode, where as Limine requires a separate boot partition for both BIOS and EFI booting. A BIOS test for Limine would require getting NixOS to generate a boot partition in spite of EFI being disabled.
