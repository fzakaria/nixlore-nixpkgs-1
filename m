From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-tools: init at 1.0.20240213
Date: Thu, 22 Aug 2024 09:54:53 +0000
Message-ID: <331582.rc1726742195@nixpkgs.nixlore.dev>
In-Reply-To: <331582.patch.01b13b9a3642@nixpkgs.nixlore.dev>
References: <331582@nixpkgs.nixlore.dev> <331582.patch.01b13b9a3642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331582#discussion_r1726742195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amneziawg-tools/package.nix b/pkgs/by-name/am/amneziawg-tools/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "WITH_SYSTEMDUNITS=yes"
> +    "WITH_WGQUICK=yes"
> +  ];
> +
> +  postFixup =
> +    ''
> +      substituteInPlace $out/lib/systemd/system/awg-quick@.service \
> +        --replace /usr/bin $out/bin

```suggestion
        --replace-fail /usr/bin $out/bin
```
