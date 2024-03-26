From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslay: fix package
Date: Tue, 26 Mar 2024 09:44:40 +0000
Message-ID: <298958.rc1538897521@nixpkgs.nixlore.dev>
In-Reply-To: <298958.rc1538813425@nixpkgs.nixlore.dev>
References: <298958@nixpkgs.nixlore.dev> <298958.rc1538813425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298958#discussion_r1538897521
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -12,22 +20,21 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
> -  nativeBuildInputs = [ cmake ];
> -
> -  cmakeFlags = [
> -    (lib.cmakeBool "WSLAY_TESTS" true)
> -  ];
> +  nativeBuildInputs = [autoreconfHook pkg-config sphinx];

I didn't realize that. Now the code is formatted by nixfmt-rfc-style.
