From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-cheatsheet: init at 0.30.0.2
Date: Wed, 24 Jan 2024 13:04:30 +0000
Message-ID: <274831.rc1464885669@nixpkgs.nixlore.dev>
In-Reply-To: <274831.patch.a8154b773386@nixpkgs.nixlore.dev>
References: <274831@nixpkgs.nixlore.dev> <274831.patch.a8154b773386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274831#discussion_r1464885669
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix b/pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/mpv/scripts
> +    # Taken from Makefile
> +    browserify --bare src/index.js > $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
> +
> +    runHook postInstall
> +  '';

```suggestion
  buildPhase = ''
    make dist/${finalAttrs.passthru.scriptName}
  '';

  installPhase = ''
    runHook preInstall

    install -D dist/${finalAttrs.passthru.scriptName} $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}

    runHook postInstall
  '';
```
