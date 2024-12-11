From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 21:17:59 +0000
Message-ID: <364360.rc1881016561@nixpkgs.nixlore.dev>
In-Reply-To: <364360.r2497024714@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.r2497024714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881016561
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out/bin
> +    cp hellwal $out/bin/
> +
> +    mkdir -p $out/share/docs/hellwal/templates
> +    cp -r templates/* $out/share/docs/hellwal/templates
> +
> +    mkdir -p $out/share/docs/hellwal/themes
> +    cp -r themes/* $out/share/docs/hellwal/themes/

```suggestion
    install -Dm755 hellwal -t $out/bin

    mkdir -p $out/share/docs/hellwal
    cp -r templates themes $out/share/docs/hellwal
```
