From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Thu, 02 Jan 2025 22:58:50 +0000
Message-ID: <364133.rc1901356737@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r1901356737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  extracted = appimageTools.extract { inherit pname version src; };
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${extracted}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

```suggestion
    install -m 444 -D ${extracted}/zoho-mail-desktop.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=zoho-mail-desktop'
```
