From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11-provider: init at 0.3
Date: Wed, 10 Apr 2024 06:10:09 +0000
Message-ID: <300411.rc1558897643@nixpkgs.nixlore.dev>
In-Reply-To: <300411.rc1558887109@nixpkgs.nixlore.dev>
References: <300411@nixpkgs.nixlore.dev> <300411.rc1558887109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300411#discussion_r1558897643
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    # Makefile redirects to logfiles; make sure we can catch them.
> +    for name in softokn softhsm; do
> +      ln -s /dev/stderr tests/setup-$name.log
> +    done
> +  '';
> +
> +  preConfigure = "autoreconf -fi";

Didn't have any idea this existed, good call!
