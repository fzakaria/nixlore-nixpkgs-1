From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Sun, 12 Apr 2026 20:45:57 +0000
Message-ID: <405028.rc3070149664@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc2318915263@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc2318915263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r3070149664
X-GitHub-Login: Bohreromir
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

works w/o so removed
