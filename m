From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 08 Dec 2023 21:10:50 +0000
Message-ID: <271496.rc1421029649@nixpkgs.nixlore.dev>
In-Reply-To: <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1421029649
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm755 usr/bin/surrealist -t $out/bin
> +    install -Dm644 usr/share/applications/surrealist.desktop -t $out/share/applications
> +    install -Dm644 usr/share/icons/hicolor/32x32/apps/surrealist.png -t $out/share/icons/hicolor/32x32/apps
> +    install -Dm644 usr/share/icons/hicolor/128x128/apps/surrealist.png -t $out/share/icons/hicolor/128x128/apps
> +    install -Dm644 usr/share/icons/hicolor/256x256@2/apps/surrealist.png -t $out/share/icons/hicolor/256x256@2/apps

nit: no need for write permissions, since nix store is read only.

```suggestion
    install -Dm555 usr/bin/surrealist -t $out/bin
    cp -r usr/share $out
    chmod -R 444 $out/share
```
