From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Mon, 05 May 2025 01:33:45 +0000
Message-ID: <404242.rc2072770520@nixpkgs.nixlore.dev>
In-Reply-To: <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2072770520
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +    --add-flags "$out/lib/${pname}/resources/app.asar --no-startup-window"  # Prevent startup window
> +
> +    # Install all icons in their specific resolutions
> +    mkdir -p $out/share/icons/hicolor
> +    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
> +  '';

```suggestion
  installPhase = ''    
    runHook preInstall

    mkdir -p $out/lib/${pname} $out/bin

    cp -r opt/Scalar/* $out/lib/${pname}/

    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
    --add-flags "$out/lib/${pname}/resources/app.asar --no-startup-window"  # Prevent startup window

    # Install all icons in their specific resolutions
    mkdir -p $out/share/icons/hicolor
    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/

    runHook postInstall
  '';
```
