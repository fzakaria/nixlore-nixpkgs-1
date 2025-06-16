From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 16:10:30 +0000
Message-ID: <417133.rc2150378325@nixpkgs.nixlore.dev>
In-Reply-To: <417133.rc2150225054@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.rc2150225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2150378325
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    for svg in $out/share/icons/hicolor/*/apps/page.codeberg.zynequ.Kapitano*.svg; do
> +          if [ -f "$svg" ]; then
> +            rm "$svg"
> +            echo "Removed SVG icon: $svg"
> +          fi
> +        done
> +        ${gtk4}/bin/gtk4-update-icon-cache -f -t $out/share/icons/hicolor
> +  '';

> It's just an error that the icon can't be found

How does it look like exactly?

> AUR is to copy the icon separately

I don't think that package is correct as well. It at least failed to provide `"${startdir}/page.codeberg.zynequ.Kapitano.svg"`.
