From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Wed, 18 Dec 2024 22:23:39 +0000
Message-ID: <357021.rc1890907110@nixpkgs.nixlore.dev>
In-Reply-To: <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev> <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#discussion_r1890907110
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    mv usr/share $out/share
> +    mkdir -p $out/share/falkor
> +    sed -i "s|Exec=.*|Exec=falkor|" $out/share/applications/*.desktop
> +    mv opt/falkor/resources $out/share/falkor/resources
> +    mv opt/falkor/resources.pak $out/share/falkor/resources.pak
> +    mv opt/falkor/locales $out/share/falkor/locales

```suggestion
    mv opt/falkor/{resources,resources.pak,locales} $out/share/falkor
```

a small nit
