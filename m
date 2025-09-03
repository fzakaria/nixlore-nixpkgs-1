From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:03:24 +0000
Message-ID: <405028.rc2318915263@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318915263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,144 @@
> [...]
> +
> +    # Create wrapper script
> +    makeWrapper ${pythonEnv}/bin/python3 $out/bin/artisan \
> +      --add-flags "$out/share/artisan/artisan.py" \
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/artisan" \
> +      --set QT_QPA_PLATFORM xcb \
> +      --prefix PATH : ${lib.makeBinPath [ libusb1 ]} \
> +      --prefix LD_LIBRARY_PATH : ${

Can we avoid setting LD_LIBRARY_PATH?
