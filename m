From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Wed, 13 Mar 2024 13:07:17 +0000
Message-ID: <292338.rc1523228230@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1523228230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/pixmaps
> +
> +    cp $src/assets/gpustat.desktop $out/share/applications
> +    cp $src/assets/icon_* $out/share/pixmaps

Usually you don't need to refer to `$src`.

```suggestion
    cp assets/gpustat.desktop $out/share/applications
    cp assets/icon_* $out/share/pixmaps
```
