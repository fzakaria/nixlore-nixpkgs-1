From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 18:17:39 +0000
Message-ID: <386368.rc1977968734@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1977968734
X-GitHub-Login: lzcunt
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

Set installEfi to true here, and maybe a BIOS test would be beneficial. Not sure if this would work without canTouchEfiVariables - it should on sane firmware AFAIK. It's probably best to keep it. Applies to the other test as well
