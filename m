From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Wed, 06 Dec 2023 23:53:03 +0000
Message-ID: <272565.rc1418129211@nixpkgs.nixlore.dev>
In-Reply-To: <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev> <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#discussion_r1418129211
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mv pulseaudio-control.bash pulseaudio-control
> +    install -Dm755 pulseaudio-control -t $out/bin
> +    wrapProgram "$out/bin/pulseaudio-control" \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ bash coreutils gawk pulseaudio ]}"

The program doesn't seem to execute itself from `$PATH`. It would be problematic anyway, since the binary has been renamed. Let's remove `$out/bin` from `$PATH`

```suggestion
      --prefix PATH : "${lib.makeBinPath [ bash coreutils gawk pulseaudio ]}"
```
