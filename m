From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: only use fuse on linux systems
Date: Wed, 15 May 2024 08:48:26 +0000
Message-ID: <311883.rc1601221864@nixpkgs.nixlore.dev>
In-Reply-To: <311883.patch.75f6aca38b59@nixpkgs.nixlore.dev>
References: <311883@nixpkgs.nixlore.dev> <311883.patch.75f6aca38b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311883#discussion_r1601221864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -26,11 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +      (fetchpatch2 {
> +      name = "add-a-conditional-check-for-darwin-and-NetBSD.patch";
> +      url = "https://gitlab.com/Remmina/Remmina/-/commit/3b681398c823e070c7f780166b9d9fc2158e66c1.diff";
> +      hash = "sha256-Ovdrsl9bftXiuXV+sqvDP9VGuXQZzC5VKOmkYmBXhNA=";
> +    })
> +  ];

```suggestion
    (fetchpatch2 {
      name = "add-a-conditional-check-for-darwin-and-NetBSD.patch";
      url = "https://gitlab.com/Remmina/Remmina/-/commit/3b681398c823e070c7f780166b9d9fc2158e66c1.diff";
      hash = "sha256-Ovdrsl9bftXiuXV+sqvDP9VGuXQZzC5VKOmkYmBXhNA=";
    })
  ];
```
