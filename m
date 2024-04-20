From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sat, 20 Apr 2024 17:50:13 +0000
Message-ID: <304349.rc1573354793@nixpkgs.nixlore.dev>
In-Reply-To: <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573354793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -178,68 +193,181 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> -  '' + lib.optionalString stdenv.isDarwin ''
> -    mkdir -p $out/Applications
> -    cp -r mpv.app $out/Applications
> -  '';
> +    ''sed -e '/Icon=/ ! s|mpv|umpv|g; s|^Exec=.*|Exec=umpv %U|' \
> +        mpv.desktop > umpv.desktop''
> +    ''printf "NoDisplay=true\n" >> umpv.desktop''
> +    ''popd''

Same here
