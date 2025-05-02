From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 02 May 2025 22:50:24 +0000
Message-ID: <306767.rc2072219924@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2072219924
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    pushd ..
> +
> +    install -Dm 755 build/pd.x86_64 $out/bin/pd
> +
> +    install -Dm 644 dist/linux/*.desktop -t $out/share/applications/

Included desktop file doesn't work. It points to
```
Exec=io.github.fgsfdsfgs.perfect_dark.sh
```

which even if included doesn't appear to work out of the box. It looks like it simply sets up the appdata directory and decides which executable to run. Should be able to remake with `makeDesktopItem`
