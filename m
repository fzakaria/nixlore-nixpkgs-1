From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt: init at 1.34
Date: Tue, 02 Jul 2024 09:54:39 +0000
Message-ID: <322846.rc1662228643@nixpkgs.nixlore.dev>
In-Reply-To: <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
References: <322846@nixpkgs.nixlore.dev> <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322846#discussion_r1662228643
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  CGO_ENABLED = 1;
> +
> +  postInstall = ''
> +    mv $out/bin/Picocrypt $out/bin/picocrypt-gui
> +    d=$out/share/icons/hicolor/scalable/apps/
> +    mkdir -p $d
> +    cp $src/images/key.svg $d/picocrypt.svg

```suggestion
    install -Dm644 -t $out/share/icons/hicolor/scalable/apps images/key.svg 
```

The above two lines can be removed.
