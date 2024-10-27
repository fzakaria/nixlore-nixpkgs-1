From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Sun, 27 Oct 2024 02:14:20 +0000
Message-ID: <348756.rc1817965352@nixpkgs.nixlore.dev>
In-Reply-To: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1817965352
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preConfigure
> +    ./autogen.sh
> +    ./configure --prefix=$out --without-tls
> +    runHook postConfigure
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = "make check";

That's the default (or `test` depending on the conditional https://github.com/NixOS/nixpkgs/blob/d31617bedffa3e5fe067feba1c68b1a7f644cb4f/pkgs/stdenv/generic/setup.sh#L1485)
