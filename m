From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:00:11 +0000
Message-ID: <413657.rc2132257397@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132257397
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    xorg.libXrandr
> +    xorg.libxcb
> +  ];
> +
> +  version = "2.0.4";
> +
> +  selectSystem = attrs:
> +    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

The `throw` is unnecessary as evaluation would fail far earlier than this on unsupported systems
```suggestion
    attrs.${stdenv.hostPlatform.system};
```
