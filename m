From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: use SeaBIOS' `passthru.firmware` attribute
Date: Mon, 30 Sep 2024 01:26:32 +0000
Message-ID: <345324.rc1780301886@nixpkgs.nixlore.dev>
In-Reply-To: <345324.rc1780299987@nixpkgs.nixlore.dev>
References: <345324@nixpkgs.nixlore.dev> <345324.rc1780299987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345324#discussion_r1780301886
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -390,7 +390,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
>  
> -    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
> +    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios.firmware}"

I named it `firmware` for parity with OVMF: https://github.com/NixOS/nixpkgs/blob/fe370c252d033f31e138582a8c5d4d8d2e3d8897/pkgs/applications/virtualization/OVMF/default.nix#L192

It looks pretty when they're close together, like in the Xen `with-system` options.

Still, this is a minor thing. Renamed.
