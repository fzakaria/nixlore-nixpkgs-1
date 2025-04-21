From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Mon, 21 Apr 2025 12:18:23 +0000
Message-ID: <393761.rc2052324386@nixpkgs.nixlore.dev>
In-Reply-To: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2052324386
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  strictDeps = true;
> +
> +  # https://git.causal.agency/libretls/about/
> +  preConfigure = ''
> +    autoreconf -fi
> +  '';

Can you replacce this with `autoreconfHook` instead? You can pass custom flags with `autoreconfFlags`.

Also, prefer to use `--long` flags if possible.
