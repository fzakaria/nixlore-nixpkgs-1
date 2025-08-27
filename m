From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:02:31 +0000
Message-ID: <306767.rc2302721447@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302721447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preInstall
> +
> +    pushd ..
> +    install -Dm755 build/pd.* $out/bin/io.github.fgsfdsfgs.perfect_dark
> +    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
> +            -t $out/share/applications
> +    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.png \
> +            -t $out/share/icons/hicolor/scalable/apps

```suggestion
    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.png \
            -t $out/share/icons/hicolor/256x256/apps
```

**issue**: this PNG file is 256x256 not a scalable svg file.
