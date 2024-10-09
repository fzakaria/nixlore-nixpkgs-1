From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Wed, 09 Oct 2024 01:55:15 +0000
Message-ID: <341429.rc1792687404@nixpkgs.nixlore.dev>
In-Reply-To: <341429.rc1792265234@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.rc1792265234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1792687404
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-seabios/package.nix b/pkgs/by-name/qu/qubes-seabios/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      config,
> +      target ? "",
> +      outBin,
> +      name,
> +    }:
> +    stdenv.mkDerivation {
> +      inherit version;
> +      src = seabios.src;

?..

There is explicit `src = seabios.src` line, and no `inherit src`, which will not work since this will cause duplicate attribute error.

It also does work, after all :D
