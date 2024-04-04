From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Thu, 04 Apr 2024 09:31:34 +0000
Message-ID: <300104.rc1551325722@nixpkgs.nixlore.dev>
In-Reply-To: <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1551325722
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libadwaita
> +    (python3.withPackages (ps: with ps; [
> +      dbus-python
> +      pygobject3
> +      pillow
> +    ]))
> +  ];
> +

```suggestion
preFixup = ''
  gappsWrapperArgs+=(
    --prefix PATH : ${lib.makeBinPath [ glib xdg-user-dirs ]}
  )
'';
```

Didn't wrap `swaymsg` as it is part of `sway` package. We'd assume it is there.
