From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Fri, 18 Jul 2025 04:33:26 +0000
Message-ID: <424810.rc2214871971@nixpkgs.nixlore.dev>
In-Reply-To: <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev> <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810#discussion_r2214871971
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
> @@ -19,7 +19,8 @@ stdenvNoCC.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/share/fonts/opentype
> -    cp "iA Writer Mono/Static/"*.ttf $out/share/fonts/opentype/
> +    cp -R $src/iA\ Writer\ Mono/Static/*.ttf $out/share/fonts/truetype
> +    cp -R $src/iA\ Writer\ Mono/Variable/*.ttf $out/share/fonts/truetype

1. `$src/` prefix is not necessary, the CWD is already inside a copy of the source. 
2. Choose one: static and variable font files have the same content, the only difference is that the former have separate files for different widths, and the latter combines all widths into one file
