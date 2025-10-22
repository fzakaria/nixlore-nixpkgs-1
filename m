From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Wed, 22 Oct 2025 17:43:35 +0000
Message-ID: <364133.rc2452852775@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2452852775
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/share/lib/${pname}
> +
> +    cp -r ${extracted}/usr/* $out/
> +    cp -r ${extracted}/{locales,resources} $out/share/lib/${pname}/
> +
> +    cp ${extracted}/${pname}.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

```suggestion
    mkdir -p $out/share/lib/zoho-mail-desktop

    cp -r ${extracted}/usr/* $out/
    cp -r ${extracted}/{locales,resources} $out/share/lib/zoho-mail-desktop/

    cp ${extracted}/${pname}.desktop $out/share/applications/
    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=zoho-mail-desktop'
```
#277994
