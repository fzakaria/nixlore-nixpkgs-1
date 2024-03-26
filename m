From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslay: fix package
Date: Tue, 26 Mar 2024 08:53:43 +0000
Message-ID: <298958.rc1538813425@nixpkgs.nixlore.dev>
In-Reply-To: <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
References: <298958@nixpkgs.nixlore.dev> <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298958#discussion_r1538813425
X-GitHub-Login: wegank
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

This doesn't comply with [RFC 0166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#attribute-sets-and-lists). Are you using Alejandra? I'd suggest using `nixfmt-rfc-style` for PRs to Nixpkgs.
