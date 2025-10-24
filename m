From: "juliuskreutz" <juliuskreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 24 Oct 2025 12:46:00 +0000
Message-ID: <364133.rc2460274313@nixpkgs.nixlore.dev>
In-Reply-To: <364133.rc2459544975@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.rc2459544975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2460274313
X-GitHub-Login: juliuskreutz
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

From my tests the icons don't get copied over. This is also the workflow mentioned in the [nix manual](https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-appimageTools-extracting) on that topic.
