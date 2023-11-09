From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: init at unstable-2023-11-08
Date: Thu, 09 Nov 2023 00:27:43 +0000
Message-ID: <266138.rc1387341527@nixpkgs.nixlore.dev>
In-Reply-To: <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
References: <266138@nixpkgs.nixlore.dev> <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266138#discussion_r1387341527
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +  '';
> +
> +  nativeBuildInputs = [ rustPlatform.bindgenHook cmake just pkg-config which lld util-linuxMinimal ];
> +  buildInputs = [ libxkbcommon fontconfig freetype expat wayland linux-pam ];

```suggestion
  buildInputs = [ libxkbcommon wayland linux-pam ];
```

It seems `fontconfig`, `freetype,` and `expat` aren't actually used here too
