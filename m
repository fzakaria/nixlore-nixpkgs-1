From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sat, 11 Nov 2023 23:46:09 +0000
Message-ID: <265735.rc1390301930@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390301930
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,152 @@
> [...]
> +      "origin": "pdfium-binaries/nixos",
> +      "flags": []
> +    }
> +    END
> +
> +    cp "${pdfium-bin}/lib/libpdfium.so" src/pypdfium2_raw/libpdfium.so
> +
> +    export PDFIUM_PLATFORM=prepared!${pdfium.platform}:${toString pdfiumVersion_build}

In a bash shell I think you have to wrap the value in `'` because of the `!`.
