From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: clean up file names
Date: Sat, 21 Feb 2026 15:12:15 +0000
Message-ID: <290000.rc2836267287@nixpkgs.nixlore.dev>
In-Reply-To: <290000.patch.dfca035a4aaf@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev> <290000.patch.dfca035a4aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000#discussion_r2836267287
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
> @@ -71,7 +72,10 @@ stdenvNoCC.mkDerivation rec {
>            fi
>          done
>        ''
> -  );
> +  )
> +  + ''
> +    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/noto/*

Can we add `rename` into `nativeBuildInputs` and use it from PATH or is there a reason for interpolating the absolute path here?
