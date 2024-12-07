From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add Darwin support
Date: Sat, 07 Dec 2024 04:15:42 +0000
Message-ID: <361956.rc1874244075@nixpkgs.nixlore.dev>
In-Reply-To: <361956.rc1870629580@nixpkgs.nixlore.dev>
References: <361956@nixpkgs.nixlore.dev> <361956.rc1870629580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361956#discussion_r1874244075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
> @@ -32,32 +32,48 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      runHook preInstall
> +    ''
> +    + (
> +      if stdenv.isDarwin then
> +        ''
> +          install -d $out/Applications
> +          mv oscar/OSCAR.app $out/Applications

I'm not very sure about that, but I got a request at https://github.com/NixOS/nixpkgs/pull/360354#issuecomment-2510930583. As it doesn't hurt anything and it ease test when reviewing new versions, I'd suggest to add it as well.
