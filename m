From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 24 Oct 2025 09:38:15 +0000
Message-ID: <364133.rc2459544975@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2459544975
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -r ${finalAttrs.extracted}/{locales,resources} $out/share/lib/zoho-mail-desktop/
> +
> +    cp ${finalAttrs.extracted}/zoho-mail-desktop.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=zoho-mail-desktop'
> +
> +    runHook postInstall
> +  '';

```suggestion
  extraInstallCommands = ''
    cp ${extracted}/zoho-mail-desktop.desktop $out/share/applications/
    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=zoho-mail-desktop'
  '';
```
this is self explanatory i think. also, if the AppImage has an icon bundled, we can install that too.
