From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Sat, 13 Apr 2024 10:48:23 +0000
Message-ID: <301557.rc1563946992@nixpkgs.nixlore.dev>
In-Reply-To: <301557.patch.00090a642949@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev> <301557.patch.00090a642949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#discussion_r1563946992
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pyglet
> +    tomli
> +    tomli-w
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp files/wlr-layout-ui.desktop $out/share/applications

Please use `insall` command:
```
install -Dm644 files/wlr-layout-ui.desktop $out/share/applications/wlr-layout-ui.desktop
```
`mkdir` is not necessary in this case.
