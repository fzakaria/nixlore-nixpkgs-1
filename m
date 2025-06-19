From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Thu, 19 Jun 2025 17:25:06 +0000
Message-ID: <417133.rc2157430564@nixpkgs.nixlore.dev>
In-Reply-To: <417133.rc2150225054@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.rc2150225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2157430564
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

Let me guess:
1. you didn't change hash after you turned on `fetchLFS` of `fetchFromGitea`.
2. you still get a svg with an embedded png file.
