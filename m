From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Tue, 22 Oct 2024 11:22:56 +0000
Message-ID: <348756.rc1810538139@nixpkgs.nixlore.dev>
In-Reply-To: <348756.rc1810341327@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.rc1810341327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1810538139
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ./configure --prefix=$out --without-tls
> +    make
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = "make check";
> +
> +  installPhase = "make install";

Thanks, I've done those. It works fine without the `installPhase`, so I've omitted that
