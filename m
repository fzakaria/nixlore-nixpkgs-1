From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:03:31 +0000
Message-ID: <270727.rc1409806832@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408517098@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408517098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409806832
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -62,6 +62,21 @@ let
> [...]
> +    {
> +      nativeBuildInputs = with pkgs; [ black ruff mypy ];
> +      buildInputs = [ pkgs.python3 ];
> +    } ''
> +    install ${./build-composefs-dump.py} $out
> +    patchShebangs --host $out
> +
> +    black --check --diff $out

We do something very similar for  systemd-boot-builder.py: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L54C3-L63C6

It's a tradeoff I'm willing to make. There is no other way we can enforce linting and formatting.

@Mic92 Ruff's warning scares me :D I have high confidence in black but not yet in ruff formatting.
