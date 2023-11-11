From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sat, 11 Nov 2023 23:41:45 +0000
Message-ID: <265735.rc1390301659@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390301659
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,152 @@
> [...]
> +  # https://github.com/pypdfium2-team/pypdfium2/tree/30c60af438b7cd90e22d42dd2ba5bffdeb568c42#install-source-caller
> +  # with the addition of `--compile-libdirs`, which fixes `ctypesgen` warning:
> +  #     WARNING: Could not load library 'pdfium'. Okay, I'll try to load it at runtime instead.
> +  preConfigure = ''
> +    "${ctypesgen_pypdfium_fork}/bin/ctypesgen" \
> +      --library pdfium \
> +      --compile-libdirs "${pdfium-bin}/lib" \
> +      --runtime-libdirs "${pdfium-bin}/lib" \

I think `--runtime-libdirs` should be `.`, supposing `${pdfium-bin}` is not available at runtime?
Or if it is, you wouldn't have to copy in the binary below.
