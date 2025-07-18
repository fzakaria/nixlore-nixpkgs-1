From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Fri, 18 Jul 2025 08:11:23 +0000
Message-ID: <424810.rc2215343881@nixpkgs.nixlore.dev>
In-Reply-To: <424810.rc2214871971@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev> <424810.rc2214871971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810#discussion_r2215343881
X-GitHub-Login: RichardJActon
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

Thanks I saw that both the static and variable ones were in the duospace package - didn't know the different so assumed I should add them here too. Did some quick reading - the variable ones seem like the more efficient choice.
