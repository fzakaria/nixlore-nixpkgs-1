From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: init at 3.0.0
Date: Sat, 19 Apr 2025 12:38:07 +0000
Message-ID: <397942.rc2051468019@nixpkgs.nixlore.dev>
In-Reply-To: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev> <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942#discussion_r2051468019
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +
> +    if [ -d src/resources/icons ]; then
> +      if [ -f src/resources/icons/AppIcon.png ]; then
> +        cp src/resources/icons/AppIcon.png $out/share/pixmaps/skyemu.png
> +      fi
> +    fi
> +  '';

```suggestion
  postInstall = ''
    install -Dm644 src/resources/icons/AppIcon.png $out/share/pixmaps/skyemu.png
  '';
```

Let it fail if icon isn't installed
