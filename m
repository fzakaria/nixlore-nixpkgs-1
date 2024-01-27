From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rwpspread: init at 0.1.8
Date: Sat, 27 Jan 2024 01:05:12 +0000
Message-ID: <284144.rc1468267698@nixpkgs.nixlore.dev>
In-Reply-To: <284144.rc1468264739@nixpkgs.nixlore.dev>
References: <284144@nixpkgs.nixlore.dev> <284144.rc1468264739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284144#discussion_r1468267698
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rw/rwpspread/package.nix b/pkgs/by-name/rw/rwpspread/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [
> +    libxkbcommon
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  meta = with lib; {

I think you can use `finalAttrs` for this — I used it in my PR to avoid a `rec`.
