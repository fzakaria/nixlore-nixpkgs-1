From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-fonts: init at 1.0.3
Date: Sun, 07 Jan 2024 15:34:20 +0000
Message-ID: <279387.rc1444026673@nixpkgs.nixlore.dev>
In-Reply-To: <279387@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387#discussion_r1444026673
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-fonts/default.nix b/pkgs/data/fonts/apple-fonts/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    7z x 'NY Fonts.pkg'
> +    7z x 'Payload~'
> +    mv Library/Fonts/* $out/fontfiles
> +    mkdir -p $out/usr/share/fonts/OTF $out/usr/share/fonts/TTF
> +    mv $out/fontfiles/*.otf $out/usr/share/fonts/OTF
> +    mv $out/fontfiles/*.ttf $out/usr/share/fonts/TTF
> +    rm -rf $out/fontfiles
> +  '';

```suggestion
    rm -rf $out/fontfiles

    runHook postInstall
  '';
```
