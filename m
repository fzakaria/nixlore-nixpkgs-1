From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Fri, 28 Jun 2024 11:11:28 +0000
Message-ID: <315139.rc1658525789@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1658525789
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  postFixup = ''
> +    patchelf $out/app/finamp --add-needed libisar.so --add-needed libmpv.so --add-rpath ${lib.makeLibraryPath [ mpv ]}
> +  '';
> +
> +  postInstall = ''
> +    d=$out/share/icons/hicolor/scalable/apps
> +    mkdir -p $d
> +    cp $src/assets/icon/icon_foreground.svg $d/finamp.svg

```suggestion
    install -Dm644 $src/assets/icon/icon_foreground.svg $d/finamp.svg
```

No need to `mkdir`.
