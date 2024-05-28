From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Tue, 28 May 2024 11:21:09 +0000
Message-ID: <279560.rc1617049540@nixpkgs.nixlore.dev>
In-Reply-To: <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1617049540
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +    install -m 444 -D ${appimageContents}/muffon.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/muffon.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

`--replace` is deprecated. Consider using `--replace-fail` or `--replace-warn`
```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
```
