From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mighty-mike: init at 3.0.2-unstable
Date: Thu, 14 Nov 2024 16:21:06 +0000
Message-ID: <355139.rc1842530007@nixpkgs.nixlore.dev>
In-Reply-To: <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
References: <355139@nixpkgs.nixlore.dev> <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355139#discussion_r1842530007
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share/MightyMike"
> +    mv Data ReadMe.txt "$out/share/MightyMike/"
> +    install -Dm755 {.,$out/bin}/MightyMike
> +    wrapProgram $out/bin/MightyMike --chdir "$out/share/MightyMike"
> +    install -Dm644 $src/packaging/io.jor.mightymike.desktop $out/share/applications/mightymike.desktop
> +    install -Dm644 $src/packaging/io.jor.mightymike.png $out/share/pixmaps/mightymike-desktopicon.png
> +    runHook postInstall

```suggestion
    runHook preInstall

    mkdir -p "$out/share/MightyMike"
    mv Data ReadMe.txt "$out/share/MightyMike/"

    install -Dm755 {.,$out/bin}/MightyMike
    wrapProgram $out/bin/MightyMike --chdir "$out/share/MightyMike"

    install -Dm644 $src/packaging/io.jor.mightymike.desktop $out/share/applications/mightymike.desktop
    install -Dm644 $src/packaging/io.jor.mightymike.png $out/share/pixmaps/mightymike-desktopicon.png

    runHook postInstall
```
