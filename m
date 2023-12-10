From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seabios: 1.16.2 -> 1.16.3 (plus misc updates)
Date: Sun, 10 Dec 2023 18:35:15 +0000
Message-ID: <271008.rc1421797007@nixpkgs.nixlore.dev>
In-Reply-To: <271008.patch.76a0cbc7fdb9@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev> <271008.patch.76a0cbc7fdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008#discussion_r1421797007
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      SeaBIOS is an open source implementation of a 16bit x86 BIOS.
> +      It can run in an emulator or it can run natively on x86 hardware with the
> +      use of coreboot.
> +    '';
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    platforms = with lib.platforms;
> +      lib.intersectLists (unix) (x86);

I think we use inspect patterns rather than intersection for this type of stuff.
