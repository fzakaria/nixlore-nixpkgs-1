From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shiru: init at v6.1.4
Date: Tue, 08 Jul 2025 15:37:34 +0000
Message-ID: <423509.rc2192856541@nixpkgs.nixlore.dev>
In-Reply-To: <423509.patch.a0131886d458@nixpkgs.nixlore.dev>
References: <423509@nixpkgs.nixlore.dev> <423509.patch.a0131886d458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423509#discussion_r2192856541
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shiru/package.nix b/pkgs/applications/video/shiru/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    
> +    # Copy icon
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    cp ${appimageContents}/shiru.png $out/share/icons/hicolor/512x512/apps/
> +    
> +    # Fix desktop entry
> +    substituteInPlace $out/share/applications/shiru.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Do not rely on the main executable matching the program name, use the needed string explicitly
