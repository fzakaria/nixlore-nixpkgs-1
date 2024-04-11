From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jackbox-utility: init at 1.3.7+1
Date: Thu, 11 Apr 2024 17:24:51 +0000
Message-ID: <303197.rc1561361884@nixpkgs.nixlore.dev>
In-Reply-To: <303197.patch.62216206e36a@nixpkgs.nixlore.dev>
References: <303197@nixpkgs.nixlore.dev> <303197.patch.62216206e36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303197#discussion_r1561361884
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jackbox-utility/package.nix b/pkgs/by-name/ja/jackbox-utility/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postInstall = ''
> +    cat << EOF > $out/share/applications/${pname}.desktop
> +      [Desktop Entry]
> +      Version=${version}
> +      Type=Application
> +      Name=JackboxUtility
> +      Exec=$out/bin/${pname}
> +      Icon=$out/bin/data/flutter_assets/assets/logo.png

It's better to link icon to a standard path, e.g. `$out/share/pixmaps/jackbox-utility.png` and write `icon = jackbox-utility`
