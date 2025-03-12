From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: init at 0-unstable-2023-05-20
Date: Wed, 12 Mar 2025 22:24:29 +0000
Message-ID: <380744.rc1992378583@nixpkgs.nixlore.dev>
In-Reply-To: <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev> <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744#discussion_r1992378583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    opencv-python
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ v4l-utils ]})

```suggestion
    makeWrapperArgs+=(
      "''${gappsWrapperArgs[@]}"
      --prefix PATH : ${lib.makeBinPath [ v4l-utils ]}
    )
```
