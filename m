From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Wed, 26 Feb 2025 08:26:55 +0000
Message-ID: <370955.rc1971142301@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1971142301
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -vp "$out/bin" "$out/share/man/man6" "$out/share/applications/" "$out/share/icons/hicolor/scalable/apps"
> +    install -m 555 ./advent $out/bin
> +    install -m 444 ./advent.6 $out/share/man/man6
> +    install -m 444 ./advent.desktop $out/share/applications
> +    install -m 444 ./advent.svg $out/share/icons/hicolor/scalable/apps

A possible alternative that doesn't need mkdir. You don't need to do this if you don't want to.
```suggestion
    install -Dm555 ./advent -t $out/bin
    install -Dm444 ./advent.6 -t $out/share/man/man6
    install -Dm444 ./advent.desktop -t $out/share/applications
    install -Dm444 ./advent.svg -t $out/share/icons/hicolor/scalable/apps
```

Also, man-pages should ideally be installed via `installManPage` from the `installShellFiles` helper script collection. IMO this is not a hard requirement, so you can keep it as is.
