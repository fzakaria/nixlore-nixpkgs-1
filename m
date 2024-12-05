From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add Darwin support
Date: Thu, 05 Dec 2024 05:03:58 +0000
Message-ID: <361956.rc1870629580@nixpkgs.nixlore.dev>
In-Reply-To: <361956.patch.41ce33d95104@nixpkgs.nixlore.dev>
References: <361956@nixpkgs.nixlore.dev> <361956.patch.41ce33d95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361956#discussion_r1870629580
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

Also link executable to `$out/bin` and test if it works. (otherwise `mainProgram` becomes invalid)
