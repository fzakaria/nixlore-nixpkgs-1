From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Mon, 16 Dec 2024 20:33:32 +0000
Message-ID: <357021.rc1887554038@nixpkgs.nixlore.dev>
In-Reply-To: <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev> <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#discussion_r1887554038
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv usr/share $out/share
> +    sed -i "s|Exec=.*|Exec=$out/bin/falkor|" $out/share/applications/*.desktop

```suggestion
    sed -i "s|Exec=.*|Exec=falkor|" $out/share/applications/*.desktop
```
Absolute paths can become outdated if your desktop environment copies the .desktop file out of the store.
Using just the executable name should be better, since that's always on the path anyways.
