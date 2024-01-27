From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rwpspread: init at 0.1.8
Date: Sat, 27 Jan 2024 01:01:41 +0000
Message-ID: <284144.rc1468266906@nixpkgs.nixlore.dev>
In-Reply-To: <284144.rc1468264739@nixpkgs.nixlore.dev>
References: <284144@nixpkgs.nixlore.dev> <284144.rc1468264739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284144#discussion_r1468266906
X-GitHub-Login: fsnkty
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

`with` is generally ugly imo anyway, may as well.
If only removing `rec` was as clean here :(
