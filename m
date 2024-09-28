From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] veracrypt: 1.26.7 -> 1.26.15
Date: Sat, 28 Sep 2024 21:53:48 +0000
Message-ID: <344488.rc1779805553@nixpkgs.nixlore.dev>
In-Reply-To: <344488.patch.3f03d48cd36c@nixpkgs.nixlore.dev>
References: <344488@nixpkgs.nixlore.dev> <344488.patch.3f03d48cd36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344488#discussion_r1779805553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  installPhase = ''
> +    install -Dm 755 Main/veracrypt "$out/bin/veracrypt"
> +    install -Dm 444 Resources/Icons/VeraCrypt-256x256.xpm "$out/share/pixmaps/veracrypt.xpm"
> +    install -Dm 444 License.txt -t "$out/share/doc/veracrypt/"
> +    install -d $out/share/applications
> +    substitute Setup/Linux/veracrypt.desktop $out/share/applications/veracrypt.desktop \
> +      --replace "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt" \
> +      --replace "Icon=veracrypt" "Icon=veracrypt.xpm"

```suggestion
      --replace-fail "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt" \
      --replace-fail "Icon=veracrypt" "Icon=veracrypt.xpm"
```
